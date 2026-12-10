# pp_square

### Unconstrained

```sql
dp.pp_square(
  side_length NUMERIC,
  the_geom geometry
)
```

### Constrained

```sql
dp.pp_square_constr(
  side_length NUMERIC,
  within_geom geometry,
  max_retries integer DEFAULT '-1'::integer
)
```

![The experimental distribution of 10000 points from the pp_square
function. The original point is in red; obfuscated points are in
blue.](images/square.png)

This function displaces `the_geom` by a vector chosen uniformly at random from
the square of side length `side_length`, centered at the origin.

The constrained version of this function requires a bounding geometry,
`within_geom`, be specified. Any geometry returned by `pp_square_constr` is
guaranteed to be within `within_geom`.

The unconstrained version of this function cannot fail, but the constrained
version may sometimes fail to generate a displacement vector that displaces
`the_geom` within `within_geom`. When `pp_square_constr` fails, it may retry up
to `max_retries` times. If `pp_square_constr` does not succeed after
`max_retries + 1` attempts, it returns `NULL`. Alternatively, `max_retries` can
be set to `-1` to allow unlimited attempts.

## Attribution

This function is based on the random perturbation method described in
[Armstrong, Rushton, and
Zimmerman](https://doi.org/10.1002/\(SICI\)1097-0258\(19990315\)18:5%3C497::AID-SIM45%3E3.0.CO;2-%23). The same method was also considered in
[Cassa et al.](https://doi.org/10.1186/1476-072X-7-45).

## See also

* [`pp_rand`](pp_rand.md), which displaces a geometry by randomly selecting a
  displacement vector from a disk of given radius.