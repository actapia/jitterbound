# pp_gaussian

### Unconstrained

```sql
dp.pp_gaussian(
  stddev NUMERIC,
  the_geom geometry
)
```

### Constrained

```sql
dp.pp_gaussian_constr(
  stddev NUMERIC,
  the_geom geometry,
  within_geom geometry,
  max_retries integer DEFAULT '-1'::integer
)
```

![The experimental distribution of 10000 points from the pp_gaussian
function. The original point is in red; obfuscated points are in
blue.](images/gaussian.png)


This function generates a displacement vector with $x$ and $y$ components from
independent Gaussian (normal) distributions with standard deviation `stddev`.
After a displacement vector is generated, the function returns `the_geom`,
displaced by the generated vector.

The constrained version of this function, `pp_gaussian_constr`, requires an
extra parameter, `within_geom`, and guarantees that any geometry returned is
within `within_geom`. 

The constrained function may fail to generate a suitable displacement vector
that would place `the_geom` within `within_geom`. In that case, the function may
retry generation of the displacement vector up to `max_retries` times.
Alternatively, if `max_retries` is `-1`, then `pp_gaussisan_constr` will retry
indefinitely. If all retries are exhausted `pp_gaussian_constr` returns `NULL`.

## Attribution

This function is based on the normal perturbation mask described in [Zimmerman
and Pavlik](https://doi.org/10.1111/j.0016-7363.2007.00713.x)  and the Gaussian
skew anonymization process described in [Cassa et
al.](https://doi.org/10.1186/1476-072X-7-45).

## See also

* [`pp_radial_gaussian`](pp_radial_gaussian.md), which also uses a Gaussian
  distribution for displacing geometries but selects the displacement distance
  only using a Gaussian distribution.
* [`pp_rand`](pp_rand.md), which displaces points according to uniform random
  distribution on a disk of given radius.