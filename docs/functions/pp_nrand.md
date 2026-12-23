# pp_nrand

### Unconstrained

```sql
dp.pp_nrand(
  radius NUMERIC,
  the_geom geometry,
  n INTEGER DEFAULT '4'::INTEGER,
  max_retries INTEGER DEFAULT '-1'::INTEGER
)
```

### Constrained

```sql
dp.pp_nrand_constr(
  radius NUMERIC,
  the_geom geometry,
  within_geom geometry,
  n INTEGER DEFAULT '4'::INTEGER,
  max_retries INTEGER DEFAULT '-1'::INTEGER
)
```

![The experimental distribution of 10000 points from the pp_nrand function. The
original point is in red; obfuscated points are in blue.](images/nrand.png)

This function is the N- variant of [`pp_rand`](pp_rand.md); it generates `n`
vectors uniformly at random from the disk of radius `radius` centered at the
origin. The largest such vector is used to displace `the_geom`, and the
displaced geometry is returned.

The constrained version of the function, `pp_nrand_constr`, requires that
`within_geom` be specified. Any geometries returned by `pp_nrand_constr` are
guaranteed to be within `within_geom`.

Both the constrained and the unconstrained version may fail to produce a
suitable displacement vector to displace `the_geom`. In such cases, either
function may retry up to `n * max_retries` times. If a function fails to
generate a suitable displacement vector after `n * max_retries` retries, the
function returns `NULL`. Alternatively, `max_retries` may be set to `-1` (the
default) to enable unlimited retries.

The unconstrained function, `pp_nrand`, requires a retry only when the
displacement vector generated does not lie within the disk of radius `radius`
centered at the origin; the function is unlikely to fail many times. In
contrast, the constrained function, `pp_nrand_constr`, may fail many times if it
is difficult to generate a displacement vector within the disk of radius
`radius` such that `the_geom` is within `within_geom` when displaced by the
vector.

## Attribution

The NRand method is described in [Wightman et
al.](https://doi.org/10.1109/LatinCOM.2011.6107399) as an extension to the [Rand
method](pp_rand.md) originally described in [Armstrong, Rushton, and
Zimmerman](https://doi.org/10.1002/\(SICI\)1097-0258\(19990315\)18:5%3C497::AID-SIM45%3E3.0.CO;2-%23).

## See also

* [`pp_rand`](pp_rand.md), which selects just one point from the disk of radius
  `radius`, equivalent to setting `n` to `0`.
* [`pp_ndonut`](pp_ndonut.md), which imposes a minimum radius as well as a
  maximum radius on the displacement vectors generated.
* [`pp_ndispersion`](pp_ndispersion.md), which selects displacement vectors from
  disks of given radii in two steps. When `second_radius` is set to `0` in
  `pp_ndispersion`, it becomes equivalent to `pp_nrand`, up to retry handling
  differences.
