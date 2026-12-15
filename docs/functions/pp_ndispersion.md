# pp_ndispersion

### Unconstrained

```sql
dp.pp_ndispersion(
  first_radius NUMERIC,
  second_radius NUMERIC,
  the_geom geometry,
  n INTEGER DEFAULT '4'::INTEGER,
  max_retries INTEGER DEFAULT '-1'::INTEGER
)
```

### Constrained

```sql
dp.pp_ndispersion_constr(
  first_radius NUMERIC,
  second_radius NUMERIC,
  the_geom geometry,
  within_geom geometry,
  n INTEGER DEFAULT '4'::INTEGER,
  max_retries INTEGER DEFAULT '-1'::INTEGER
)
```

![The experimental distribution of 10000 points from the pp_ndispersion
function. The original point is in red; obfuscated points are in
blue.](images/ndispersion.png)

`pp_ndispersion` is the N- extension of [`pp_dispersion`](pp_dispersion.md).
This function operates by first generating `n` displacement vectors uniformly at
random from the disk of radius `first_radius`, centered at the origin, and then
selecting the largest. `the_geom` is first displaced by this initially selected
displacement vector. `n` additional displacement vectors are then generated
uniformly at random from the disk of radius `second_radius`, and `the_geom` is
again displaced using the vector that places `the_geom` farthest from its
original location (prior to the first displacement).

The constrained version of this function, `pp_ndispersion_constr`, requires a
bounding geometry be specified as `within_geom`. The constrained function begins
by repeatedly attempting to generate a vector uniformly at random within
`first_radius`; when displaced by this vector, `the_geom` need not be within
`within_geom`. Once the initial displacement vector is generated,
`pp_ndispersion_constr` computes the displacement of `the_geom` by the
displacement vector. The function then attempts to generate a second
displacement vector uniformly at random within `second_radius` such that
`the_geom` would be within `within_geom` when displaced again by this second
vector. After this process has succeeded once, `n - 1` additional vectors are
generated within `second_radius`, and the vector that would displace `the_geom`
the farthest from its original location is selected and used to displace
`the_geom` a second time.

Like `pp_dispersion`, both the constrained and unconstrained versions on
`pp_ndispersion` can fail to displace `the_geom`. The number of retries to
generate a random point used in the displacement process is 
`2 * n * max_retries`; setting `max_retries` to `-1` (the default) allows
`pp_ndispersion` unlimited attempts.

For the unconstrained version of `pp_ndispersion`, up to `n * max_retries`
retries are allowed when generating the first displacement vector, and up to
`n * max_retries` retries are allowed when generating the second displacement 
vector.

For the constrained version of `pp_ndispersion`, a retry is used in the
following circumstances:

1. The function fails to generate one of the `n` initial displacement vectors
   inside the disk of size `first_radius`.
2. The function fails to generate the first of of the `n` second displacement
   vectors such that the vector is inside the disk of size `second_radius`, and
   displacing `the_geom` by the first selected vector and the second selected
   vector would place it within `within_geom`. In this case, the function
   retries generating the initial displacement vectors again.
3. The function fails to generate one of the remaining `n - 1` second
   displacement vector. In this case, the function retries generating the second
   displacement vector again.

## Attribution

This function is based on the NDispersion method described in [Wightman et
al.](https://doi.org/10.1109/LatinCOM.2011.6107399); it is based on the original
Dispersion method, described in the same paper, which is, in turn, a point-based
adaptation of areal techniques for geographic masking described in
[Krumm](https://doi.org/10.1007/978-3-540-72037-9_8) and [Ardagna et
al.](https://doi.org/10.1109/TDSC.2009.25)

## See also

* [`pp_dispersion`](pp_dispersion.md), which generates only one vector at each
  step and, for the unconstrained version, is equivalent to setting `n = 0`.
* [`pp_nrand`](pp_nrand.md), which displaces a geometry in one step, equivalent
  to setting `second_radius` to `0` (up to different retry handling).
