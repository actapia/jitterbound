# pp_triangle

### Unconstrained

```sql
dp.pp_triangle(
  inner_radius NUMERIC,
  outer_radius NUMERIC,
  the_geom geometry
)
```

### Constrained

```sql
dp.pp_triangle_constr(
  inner_radius NUMERIC,
  outer_radius NUMERIC,
  the_geom geometry,
  within_geom geometry,
  max_retries integer DEFAULT '-1'::integer
)
```

![The experimental distribution of 10000 points from the pp_triangle
function. The original point is in red; obfuscated points are in
blue.](images/triangle.png)

This function displaces a geometry `the_geom` by selecting a random displacement
radius and $x$ displacement, which automatically determines the $y$
displacement. The $x$ and $y$ displacements' signs are then determined randomly.

More specifically, the radius $r$ is selected uniformly at random between
`inner_radius` and `outer_radius`, and the initial $x$ displacement is selected
uniformly at random between $1$ and $r^2 - 1$. The sign of $x$ is flipped if $ r
\% 2 \ge 1 $, and the sign of $y$ is flipped or not flipped with equal
probability.

The constrained version of this function requires a parameter, `within_geom`, to
bound the resulting geometry. Any geometry returned by `pp_triangle_constr` is
guaranteed to be within `within_geom`.

The unconstrained version of this function cannot fail to generate a displaced
geometry, but the constrained version may fail to generate a displacement vector
such that `the_geom` is within `within_geom` after displacement. In the event
that the constrained function fails, the function may retry to displace
`the_geom` up to `max_retries` times. If the constrained function fails to
generate a displaced geometry after `max_retries` retries, the function returns
`NULL`. If `max_retries` is set to `-1`, the constrained function is allowed
unlimited retries.

## Attribution

This function is based on the "triangular displacement" method described by
[Murad et al.](https://doi.org/10.1145/2675682.2676399). In the original paper,
triangular displacement is stated to be a more efficient alternative to [donut
masking](pp_donut.md). The original method seems to assume that the radius is an
integer&mdash;the algorithm has been adapted to support non-integer radii.

## See also

* [`pp_donut`](pp_donut.md), the method for which `pp_triangle` was designed as
  a more efficient alternative.