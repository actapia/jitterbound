# pp_ntheta_rand

### Unconstrained

```sql
dp.pp_ntheta_rand(
  theta_a double precision,
  theta_b double precision,
  radius NUMERIC,
  the_geom geometry,
  n INTEGER DEFAULT '4'::INTEGER,
  max_retries INTEGER DEFAULT '-1'::INTEGER
)
```

```sql
dp.pp_ntheta_rand(
  radius NUMERIC,
  the_geom geometry,
  n INTEGER DEFAULT '4'::INTEGER,
  max_retries INTEGER DEFAULT '-1'::INTEGER
)
```

### Constrained

```sql
dp.pp_ntheta_rand_constr(
  theta_a double precision,
  theta_b double precision,
  radius NUMERIC,
  the_geom geometry,
  within_geom geometry,
  n INTEGER DEFAULT '4'::INTEGER,
  max_retries INTEGER DEFAULT '-1'::INTEGER
)
```

```sql
dp.pp_ntheta_rand_constr(
  radius NUMERIC,
  the_geom geometry,
  within_geom geometry,
  n INTEGER DEFAULT '4'::INTEGER,
  max_retries INTEGER DEFAULT '-1'::INTEGER
)
```

![The experimental distribution of 10000 points from the pp_ntheta_rand
function. The original point is in red; obfuscated points are in
blue.](images/ntheta_rand.png)

This is the N- variant of [`pp_theta_rand.md`](pp_theta_rand.md). Like the
original function, `pp_ntheta_rand` generates displacement vectors from a given
sector of a disk of radius `radius`. Unlike `pp_theta_rand`, this function
generates `n` such vectors and selects the longest to use as the vector to
displace `the_geom`. All `n` vectors are guaranteed to be generated from the
same sector.

The six-parameter unconstrained function and the seven-parameter constrained
function both accept angles, expressed in radians, defining the sector from
which to generate displacement vectors, whereas the four-parameter unconstrained
function and the five-parameter constrained function generate the angles that
bound the sector randomly. In the latter case, the first angle is selected
uniformly at random from $[0, \pi]$, and the second angle is the first angle
plus an offset chosen uniformly at random from $[0, \pi]$. The random
distribution of sectors is such that vectors generated from the random sectors
tend to not to be in the first quadrant.

The constrained versions of the function require that a bounding geometry,
`within_geom`, be specified. `pp_ntheta_rand_constr` guarantees that any
geometry returned will be within `within_geom`.

Both the constrained and the unconstrained versions of this function can fail at
various stages of the process of generating the displaced geometry. The number
of times that a function can fail before it returns `NULL` is controlled by the
`max_retries` parameter. A total of `n * max_retries` retries are allowed. If
`max_retries` is `-1` (the default), then unlimited retries are allowed.

The five-parameter `pp_ntheta_rand_constr` operates by first repeatedly
selecting random sectors (according to the scheme above) and attempting to
displace `the_geom` such that the resulting geometry is within `within_geom`.
Once this process has succeeded once, the function attempts to generate `n - 1`
additional such displaced geometries. Finally, the function selects and returns
the displaced geometry that is farthest from the original `the_geom`.

The unconstrained versions can fail when attempting to generate a displacement
vector within the selected sector. The constrained versions may also fail when
the displacement vector would not displace `the_geom` within `within_geom`.

More specifically, the five-parameter constrained function uses a retry under
the following circumstances:

1. After selecting a random sector, the generated initial displacement vector
   does not lie in the selected sector.

2. After selecting a random sector and generating an initial displacement vector
   within the sector, the displacement vector would not displace `the_geom`
   within `within_geom`. In this case, the function retries selecting a random
   sector and generates a displacement vector anew.

3. After generating an initial displaced geometry within `within_geom`, one of
   the `n - 1` additional displacement vectors is not generated within the
   initially selected sector. In this case, the function simply retries
   generating a displacement vector within the same sector. (No new sector is
   chosen.)

4. One of the `n - 1` additional displacement vectors is within the initially
   selected sector but would not displace `the_geom` to a location within
   `within_geom`. In this case, the function tries generating a new displacement
   vector within the same sector.

## Attribution

These functions are based on the $\theta$-rand technique described in  [Wightman
et al.](https://doi.org/10.1109/ISIEA.2013.6738976). The four-parameter
unconstrained version corresponds exactly to the original method described in
the paper.

## See also

* [`pp_theta_rand`](pp_theta_rand.md), which selects just one displacement
  vector from the given sector of the disk and is equivalent to `pp_ntheta_rand`
  when `n` is set to `0`, up to differences in retry handling.
* [`pp_nrand`](pp_nrand.md), which selects `n` vectors from the full disk of
  radius `radius`, equivalent to `pp_theta_rand` when `angle_a` is `0` and `angle_b` is `2 * PI()`.
* [`pp_nmix`](pp_nmix.md), which selects `n` vectors from a random quadrant of
  the disk of radius `radius` and averages them to get the displacement vector.
