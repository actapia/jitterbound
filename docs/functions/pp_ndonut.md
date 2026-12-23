# pp_ndonut

### Unconstrained

```sql
dp.pp_ndonut(
  inner_radius NUMERIC,
  outer_radius NUMERIC,
  the_geom geometry,
  n INTEGER DEFAULT '4'::INTEGER,
  max_retries INTEGER DEFAULT '-1'::INTEGER
)
```

### Constrained

```sql
dp.pp_ndonut_constr(
  inner_radius NUMERIC,
  outer_radius NUMERIC,
  the_geom geometry,
  within_geom geometry,
  n INTEGER DEFAULT '4'::INTEGER,
  max_retries INTEGER DEFAULT '-1'::INTEGER
)
```

![The experimental distribution of 10000 points from the pp_ndonut function. The
original point is in red; obfuscated points are in blue.](images/ndonut.png)

This function is the N- variant of the [`pp_donut`](pp_donut.md) function.
`pp_ndonut` operates by first generating `n` vectors of length greater than or
equal to `inner_radius`, but less than or equal to `outer_radius`. `pp_ndonut`
then selects the largest of these vectors and uses it to displace `the_geom`.

The constrained version, `pp_ndonut_constr`, generates `n` vectors of length
between `inner_radius` and `outer_radius` such that displacing `the_geom` by
each of the vectors would leader `the_geom` within `within_geom`. After these
`n` vectors are generated, the largest is selected and used to displace
`the_geom`.

These functions may fail to generate a displaced geometry; `max_retries`
controls the number of attempts made. A total of `n * max_retries` retries are
allowed. By setting the `max_retries` parameter to `-1` (the default), this
function can be allowed to retry indefinitely. If all retries are exhausted, the
function returns `NULL`.

For both the constrained and unconstrained function `max_retries` retries are
allowed for each of the `n` vectors to generate.

## Attribution

This function is based on the donut method described by [Hampton et
al.](https://doi.org/10.1093/aje/kwq248) and Stinchcomb in "Procedures for
geomasking to protect patient confidentiality." The basic version of donut is
implemented in [`pp_donut`](pp_donut.md); `pp_ndonut` is an extension of the
donut method based on the technique developed in [Wightman et
al.](https://doi.org/10.1109/LatinCOM.2011.6107399) for applying a obfuscation
multiple times and taking the most distant point.

## See also

* [`pp_donut`](pp_donut.md), which selects just one displacement vector instead
  of `n`, equivalent to setting `n` to `1`.
* [`pp_nrand`](pp_nrand.md), which uses only a maximum distance, equivalent to `pp_ndonut`
  with `inner_radius` set to `0`.
