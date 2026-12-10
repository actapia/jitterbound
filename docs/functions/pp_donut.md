# pp_donut

### Unconstrained

```sql
dp.pp_donut(
  inner_radius NUMERIC,
  outer_radius NUMERIC,
  the_geom geometry,
  max_retries INTEGER DEFAULT '-1'::INTEGER
)
```

### Constrained

```sql
dp.pp_donut_constr(
  inner_radius NUMERIC,
  outer_radius NUMERIC,
  the_geom geometry,
  within_geom geometry,
  max_retries integer DEFAULT '-1'::integer
)
```

![The experimental distribution of 10000 points from the pp_donut function. The
original point is in red; obfuscated points are in blue.](images/donut.png)

`pp_donut` displaces the geometry by a vector chosen uniformly at random from
the annulus with inner radius `inner_radius` and outer radius `outer_radius`.
Hence, the displacement vector is guaranteed to be at least of length
`inner_radius` and no more than length `outer_radius`.

For the constrained variant of the function, `within_geom` must be provided to
bound the displaced geometry. If `pp_donut_constr` does not return `NULL`, the
returned geometry is guaranteed to be within `within_geom`.

Generation of a displaced geometry can fail in either the unconstrained or the
constrained case. The parameter `max_retries` can be used to control the number
of times the function attempts to generate the displaced geometry. If `pp_donut`
or `pp_donut_constr` is unable to generate a satisfactory displaced geometry
after `max_retries` retries, the function returns `NULL`. By default
`max_retries` is `-1`, allowing unlimited retries.

When `the_geom` is a point, the unconstrained function is unlikely to fail many
times, provided `outer_radius` is sufficiently greater than `inner_radius`. The
constrained version is more likely to fail, depending on the relative size of
the geometry and the difference between the `inner_radius` and `outer_radius`.

## Attribution

`pp_donut` is based on the "donut geomasking" method described by [Hampton et
al.](https://doi.org/10.1093/aje/kwq248). According to
[Zandbergen](https://doi.org/10.1155/2014/567049), the same method was
previously described by Stinchcomb in "Procedures for geomasking to protect
patient confidentiality."

## See also

* [`pp_ndonut`](pp_ndonut.md), which selects $n$ displacement vectors from the
  donut and uses the largest one.
* [`pp_rand`](pp_rand.md), which uses only one radius and is equivalent to
  `pp_donut` when `inner_radius` is `0`.
* [`pp_radial_gaussian`](pp_radial_gaussian.md), which generates displacement
  vectors from a "fuzzy donut" created using a Gaussian distribution.
* [`pp_rand_dir`](pp_rand_dir.md), which selects displacement vectors with a
  fixed radius but random direction, equivalent in principle (though not in
  practice) to setting `inner_radius` and `outer_radius` to the same value.
* [`pp_triangle`](pp_triangle.md), which was designed to be a faster alternative
  to the donut method.