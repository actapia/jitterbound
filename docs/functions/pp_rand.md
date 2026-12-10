# pp_rand

### Unconstrained

```sql
dp.pp_rand(
    radius NUMERIC,
    the_geom geometry,
    max_retries INTEGER DEFAULT '-1'::INTEGER
)
```

### Constrained

```sql
dp.pp_rand_constr(
  radius NUMERIC,
  the_geom geometry,
  within_geom geometry,
  max_retries INTEGER DEFAULT '-1'::INTEGER
)
```


![The experimental distribution of 10000 points from the pp_rand function. The
original point is in red; obfuscated points are in blue.](images/rand.png)

This function implements the standard "random displacement within a circle"
function. The geometry given as `the_geom` is displaced by a vector selected
uniformly at random from a disk of radius `radius`, which should be positive.

For the constrained function, the `within_geom` parameter must be provided as a
geometry (typically a polygon). The displaced geometry, if returned, is
guaranteed to be within `within_geom`.

Generation of a displaced geometry can fail in both the constrained and the
unconstrained case. The number of times to retry generating a geometry can be
controlled using the `max_retries` parameter. When generation of a point fails
after the given number of retries, `NULL` is returned. By default, `max_retries`
is set to `-1`, allowing unlimited retries. 

For point values of `the_geom`, the unconstrained version is unlikely to fail
many times, but the constrained function may fail more frequently, depending on
the relative size of `radius` and the bounding geometry.

<!-- ## Algorithm details

A displacement vector is selected from the disk by repeatedly generating random
points within the rectangle $x, y \in [-r, r]$. A generated point's distance
from the origin is calculated; only a point with distance less than or equal to
`radius` is retained.

 -->

## Attribution

This function is based on the random displacement method described in
["Geographically Masking Health Data to Preserve
Confidentiality"](https://doi.org/10.1002/\(SICI\)1097-0258\(19990315\)18:5%3C497::AID-SIM45%3E3.0.CO;2-%23)
by Armstrong, Rushton, and Zimmerman and later referred to as "random
perturbation within a circle" by
[Zandbergen](https://doi.org/10.1155/2014/567049). The same method is referred to simply as Rand in ["Evaluation of Location Obfuscation Techniques for Privacy in Location Based Information Systems"](https://doi.org/10.1109/LatinCOM.2011.6107399) by Wightman et al.; this is where the function gets its name.

## See also

* [`pp_nrand`](pp_nrand.md), which selects the farthest of $n$ points selected 
  using the Rand algorithm.
* [`pp_donut`](pp_donut.md), which imposes a minimum displacement radius in
  addition to a maximum.
* [`pp_rand_dir`](pp_rand_dir.md), which displaces geometries in a random
  direction but not a random distance.
* [`pp_gaussian`](pp_gaussian.md), which is based on a Gaussian distribution
  instead of a uniform distribution.
* [`pp_theta_rand`](pp_theta_rand.md), which displaces geometries using vectors
  drawn from specified or random segments of the disk of given radius.
* [`pp_square`](pp_square.md), which displaces geometries using vectors drawn
  from a square instead of a disk.