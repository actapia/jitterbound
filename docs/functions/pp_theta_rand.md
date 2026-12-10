# pp_theta_rand

### Unconstrained

```sql
dp.pp_theta_rand(
  theta_a double precision,
  theta_b double precision,
  radius NUMERIC,
  the_geom geometry,
  max_retries INTEGER DEFAULT '-1'::INTEGER
)
```

```sql
dp.pp_theta_rand(
  radius NUMERIC,
  the_geom geometry,
  max_retries INTEGER DEFAULT '-1'::INTEGER
)
```

### Constrained

```sql
dp.pp_theta_rand_constr(
  theta_a double precision,
  theta_b double precision,
  radius NUMERIC,
  the_geom geometry,
  within_geom geometry,
  max_retries integer DEFAULT '-1'::integer
)
```

```sql
dp.pp_theta_rand_constr(
  radius NUMERIC,
  the_geom geometry,
  within_geom geometry,
  max_retries integer DEFAULT '-1'::integer
)
```

![The experimental distribution of 10000 points from the pp_theta_rand function.
The original point is in red; obfuscated points are in
blue.](images/theta_rand.png)

This function selects a vector uniformly at random from a given sector of the
disk of radius `radius` centered at the origin and uses the resulting vector to
displace `the_geom`. Which sector is used depends on the version of the
function.

For the five-parameter `pp_theta_rand` and the six-parameter
`pp_theta_rand_constr`, the sector of the circle from which the random vector is
selected is determined by the angles `theta_a` and `theta_b`, expressed in
radians. 

For the three-parameter `pp_theta_rand` and the four-parameter
`pp_theta_rand_constr`, the sector is chosen by selecting two angles at random.
The first angle is selected uniformly at random from $[0, \pi]$, and the second
angle is selected by summing the first with another random angle selected
uniformly from $[0, \pi]$. The resulting distribution of sectors is
intentionally biased so that random points generated within the sectors are
infrequently in the first quadrant.

The constrained versions of this function require the `within_geom` parameter.
Any geometries returned by `pp_theta_rand_constr` are guaranteed to be within
`within_geom`.

Both the unconstrained and the constrained versions of this function can fail to
generate suitable displacement vectors. When a failure occurs, the function can
retry generation of the displacement vector up to `max_retries` times. When one
of the functions fails to produce a suitable displacement vector within
`max_retries + 1` attempts, `NULL` is returned. An unlimited number of attempts
may be used by setting `max_retries` to `-1`.

The unconstrained versions of the function fail (and subsequently use a retry,
if any are left) when the displacement vector generated is not within the
correct sector of the disk of radius `radius`. The constrained versions of the
function additionally fail when the displacement vector would not place
`the_geom` within `within_geom`.

## Attribution

This method is based on the $\theta$-rand method described by [Wightman et
al.](https://doi.org/10.1109/ISIEA.2013.6738976). The actual method described in
that paper is found at [`pp_ntheta_rand`](pp_ntheta_rand.md); this method is a
version that selects only one displacement vector.

## See also

* [`pp_ntheta_rand`](pp_ntheta_rand.md), an implementation of the *original*
  $\theta$-rand algorithm that generates $n$ points in a sector and selects the
  most distant one.
* [`pp_rand`](pp_rand.md), which selects a displacement vector from the full
  disk of radius `radius`, equivalent to `pp_theta_rand` when `theta_a` is `0`
  and `theta_b` is `2 * PI()`.
* [`pp_nmix`](pp_nmix.md), which selects displacement vectors from a specified
  or random quadrant of a disk and averages them to get the final displacement
  vector.