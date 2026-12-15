# pp_nmix

### Unconstrained

```sql
dp.pp_nmix(
  quadrant INTEGER,
  radius NUMERIC,
  the_geom geometry,
  n INTEGER DEFAULT '4'::INTEGER,
  max_retries INTEGER DEFAULT '-1'::INTEGER
)
```

```sql
dp.pp_nmix(
  radius NUMERIC,
  the_geom geometry,
  n INTEGER DEFAULT '4'::INTEGER,
  max_retries INTEGER DEFAULT '-1'::INTEGER
)
```

### Constrained

```sql
dp.pp_nmix_constr(
  quadrant INTEGER,
  radius NUMERIC,
  the_geom geometry,
  within_geom geometry,
  n INTEGER DEFAULT '4'::INTEGER,
  max_retries INTEGER DEFAULT '-1'::INTEGER
)
```

```sql
dp.pp_nmix_constr(
  radius NUMERIC,
  the_geom geometry,
  within_geom geometry,
  n INTEGER DEFAULT '4'::INTEGER,
  max_retries INTEGER DEFAULT '-1'::INTEGER
)
```

![The experimental distribution of 10000 points from the pp_nmix function. The
original point is in red; obfuscated points are in blue.](images/nmix.png)

Selects `n` points from the specified `quadrant` (or from a random quadrant,
when `quadrant` is not specified), within the specified `radius`, and uses their
centroid as a displacement vector to displace `the_geom`. Quadrants are
specified in counterclockwise order starting from $0$, which corresponds to the
positive $x$ and $y$ axes.

The constrained version of this function, `pp_nmix_constr`, requires a bounding
geometry be specified as `within_geom`. Any returned geometry is guaranteed to
be within `within_geom`. 

All versions of the function may fail to generate the desired geometry and allow
up to `max_retries * n` retries. When generated geometry fails to meet certain
criteria, a retry is used; see the explanation at the end of this section for
more details regarding when the functions use retries. Set `max_retries` to `-1`
to allow unlimited retries.

The six-parameter version of the constrained function, `pp_nmix_constr(INTEGER,
NUMERIC, geometry, geometry, INTEGER, INTEGER)`, operates by repeatedly
attempting to select `n` points from the given quadrant of the disk of radius
`radius` until displacing `the_geom` by the centroid of the `n` points gives a
geometry within `within_geom`.

The five-parameter version of the constrained function, `pp_nmix_constr(NUMERIC,
geometry, geometry, INTEGER, INTEGER)`, operates by first repeatedly trying to
generate a single point from random quadrants of the disk of radius `radius`.
When this succeeds for the first time, `pp_nmix_constr` tries to generate `n -
1` additional points in the same quadrant, and, if it succeeds, it computes the
centroid of the `n` points and attempts to translate `the_geom` by the vector
defined by the centroid. If the resulting translated geometry is within
`within_geom`, the function returns the translated geometry. Otherwise,
`pp_nmix_constr` retries from the first step, generating a single point from
random quadrants again.

The six-parameter version of `pp_nmix_constr` uses a retry when the function
fails to generate a point in the desired quadrant of the disk with radius
`radius`.

The five-parameter version of `pp_nmix_constr` uses a retry under the following
circumstances:

1. The function fails to generate the initial point within the randomly chosen
   quadrant of the disk of radius `radius`.

2. The function fails to generate one of the `n - 1` additional points within
   the same quadrant of the disk of radius `radius`.

3. The centroid of the `n` generated points cannot be used to displace
   `the_geom` such that it is within `within_geom`. In this case, the function
   retries generating the initial point in a new randomly chosen quadrant.

## Attribution

This function is based on the NMix method described [Wightman et
al.](https://doi.org/10.1109/LatinCOM.2011.6107399). In turn, NMix was based on
earlier areal geographic masking techniques described in
[Krumm](https://doi.org/10.1007/978-3-540-72037-9_8) and [Ardagna et
al.](https://doi.org/10.1109/TDSC.2009.25)

## See also

* [`pp_ntheta_rand`](pp_theta_rand.md), which selects `n` displacement vectors
  from a specified or randomly selected sector of a disk and takes the largest
  such vector.