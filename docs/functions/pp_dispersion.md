# pp_dispersion

### Unconstrained

```sql
dp.pp_dispersion(
  first_radius NUMERIC,
  second_radius NUMERIC,
  the_geom geometry,
  max_retries INTEGER DEFAULT '-1'::INTEGER
)
```

### Constrained

```sql
dp.pp_dispersion_constr(
  first_radius NUMERIC,
  second_radius NUMERIC,
  the_geom geometry,
  within_geom geometry,
  max_retries integer DEFAULT '-1'::integer
)
```

![The experimental distribution of 10000 points from the pp_dispersion function.
The original point is in red; obfuscated points are in
blue.](images/dispersion.png)

This function displaces the geometry `the_geom` twice. First, `the_geom` is
displaced according to a vector drawn uniformly at random from the disk of
radius `first_radius`, centered at the origin. Second, `the_geom` is displaced
according to a vector drawn uniformly at random from the disk of radius
`second_radius`, centered at the origin.

For the constrained function, the `within_geom` parameter must be provided as a
geometry (typically a polygon). The displaced geometry, if returned, is
guaranteed to be within `within_geom`.

Generation of a displaced geometry can fail in both the unconstrained case and
the constrained case. For the unconstrained case, `max_retries` retries are
allowed for each of the displacements, so a total of `max_retries * 2 + 1`
attempts may be made to displace the geometry. For the constrained case, a total
of `max_retries * 2 + 1` attempts to generate both displacement vectors placing
`the_geom` within `within_geom` are made. When the geometry is unable to be
displaced after `max_retries * 2` retries, `NULL` is returned. If `max_retries`
is `-1` (the default), an unlimited number of retries are allowed. 

As in [`pp_rand`](pp_rand.md), generation of the displacement vectors is
unlikely to fail many times for the unconstrained case, but placing `the_geom`
within `within_geom` may take more attempts, depending on the relative size of
`the_geom` and the sum of the two radii.

## Attribution

The Dispersion algorithm was described by [Wightman et
al.](https://doi.org/10.1109/LatinCOM.2011.6107399) as a point-based adaptation
of areal techniques for geographic masking introduced in
[Krumm](https://doi.org/10.1007/978-3-540-72037-9_8) and [Ardagna et
al.](https://doi.org/10.1109/TDSC.2009.25)

## See also

* [`pp_ndispersion`](pp_ndispersion.md), which generates $n$ displacement
  vectors at each step and selects the farthest from `the_geom`.
* [`pp_rand`](pp_rand.md), which displaces the geometry only
  once&mdash;equivalent to setting `second_radius` to `0`.