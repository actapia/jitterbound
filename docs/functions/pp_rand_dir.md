# pp_rand_dir

### Unconstrained

```sql
dp.pp_rand_dir(
  radius NUMERIC,
  the_geom geometry
)
```

### Constrained

```sql
dp.pp_rand_dir_constr(
  radius numeric,
  the_geom geometry,
  within_geom geometry,
  max_retries integer DEFAULT '-1'::integer
)
```

![The experimental distribution of 10000 points from the pp_rand_dir function.
The original point is in red; obfuscated points are in
blue.](images/rand_dir.png)

This function displaces geometries using a random angle and a fixed radius.
`pp_rand_dir` selects an angle uniformly at random from $[0, 2\pi)$ and
displaces `the_geom` at that angle and radius `radius`.

The constrained version of the function requires an additional parameter,
`within_geom`, used to bound the resulting geometry. Any geometry returned by
`pp_rand_dir_constr` is guaranteed to be within `within_geom`.

The unconstrained version of the function cannot fail to generate a displaced
geometry, but the constrained version, `pp_rand_dir_constr`, may fail to select
a displacement vector of radius `radius` such that displacing `the_geom`
produces a geometry within `within_geom`. In such cases, `pp_rand_dir_constr`
may retry up to `max_retries` times. If `pp_rand_dir_constr` fails to generate a
suitable displacement vector after `max_retries` retries, it returns `NULL`. If
`max_retries` is set to `-1`, unlimited retries are allowed.

## Attribution

The approach of displacing points using a random point along a circle of a given
radius was described in [Kwan et al.](http://dx.doi.org/10.3138/X204-4223-57MK-8273)

## See also

* [`pp_rand`](pp_rand.md), which displaces geometries *within* a circle of given
radius instead of on the circle.
* [`pp_donut`](pp_donut.md), which displaces geometries within an annulus with
given inner and outer radii. In principle, `pp_donut` is equivalent to
`pp_rand_dir` when the inner and outer radii are the same.
* [`pp_radial_gaussian`](pp_radial_gaussian.md), which also displaces geometries
at an angle chosen uniformly from $[0, 2\pi)$ but also selects a distance
randomly using a Gaussian distribution.
