# pp_radial_gaussian

### Unconstrained

```sql
dp.pp_radial_gaussian(
  mean NUMERIC,
  stddev NUMERIC,
  the_geom geometry
)
```

### Constrained

```sql
dp.pp_radial_gaussian_constr(
  mean NUMERIC,
  stddev NUMERIC,
  the_geom geometry,
  within_geom geometry,
  max_retries integer DEFAULT '-1'::integer
)
```


![The experimental distribution of 10000 points from the pp_radial_gaussian
function. The original point is in red; obfuscated points are in
blue.](images/radial_gaussian.png)

This function displaces `the_geom` in a direction chosen uniformly at random
from $[0, 2\pi)$ and at a distance chosen from a Gaussian distribution with mean
`mean` and standard deviation `stddev`. The shape of the distribution of
displaced points resembles a fuzzy version of that produced by
[`pp_donut`](pp_donut.md).

The constrained version of this function requires a bounding geometry,
`within_geom`, be specified. Any geometries returned by the constrained function
are guaranteed to be within `within_geom`.

The unconstrained version of this function cannot fail to generate a displaced
geometry, but the constrained version may fail to displace `the_geom` in such a
way that the resulting geometry lies within `within_geom`. In that case,
`pp_radial_gaussian_constr` may retry up to `max_retries` times. If
`pp_radial_gaussian_constr` fails to generate a suitable geometry after
`max_retries` retries, it will return `NULL`. Alternatively, `max_retries` may
be specified as `-1`, enabling unlimited retries.

## Attribution

`pp_radial_gaussian` is based on the appearance of the "Bimodal Gaussian
Displacement" method described in
[Zandbergen](https://doi.org/10.1155/2014/567049), though it does not employ a
bimodal Gaussian distribution as described in that paper.

## See also

* [`pp_donut`](pp_donut.md), a "crisp" version with an explicitly
  specified inner and outer radius.
* [`pp_gaussian`](pp_gaussian.md), which also uses a Gaussian distribution for
  determining where to displace geometries.
