# pp_pinwheel

### Unconstrained

```sql
dp.pp_pinwheel(
    theta numeric,
    radius numeric,
    the_geom geometry
)
```

### Constrained

```sql
dp.pp_pinwheel_constr(
  theta numeric,
  radius numeric,
  the_geom geometry,
  within_geom geometry,
  max_retries integer DEFAULT '-1'::integer
)
```


![The experimental distribution of 10000 points from the pp_pinwheel function.
The original point is in red; obfuscated points are in
blue.](images/pinwheel.png)

This function displaces a geometry by projecting it at an angle $\alpha$
selected uniformly at random from $[0, 2\pi]$. The distance displaced is
determined by the [pinwheel function](#attribution) with user-defined parameters
$\theta$ and $r_{\text{max}}$,

$$f(\theta, r_{\text{max}}, \alpha) = r_{\text{max}}\frac{\alpha\text{ mod }\theta}{\theta}$$

The parameter $r_{\text{max}}$ controls the maximum distance that the geometry
may be displaced, and the parameter $\theta$ controls the distance between
"spokes" of the pinwheel. As the angle $\alpha$ approaches theta from the left,
the radius  increases, approaching $r_{\text{max}}$; at integer multiples of
$\theta$, the radius is zero.

In `pp_pinwheel` and `pp_pinwheel_constr`, $\theta$ is specified by the `theta`
parameter, and $r_{\text{max}}$ is specified by the `radius` parameter. 

The constrained version of the function, `pp_pinwheel_constr`, requires that
a bounding geometry, `within_geom`, be specified. Any geometry returned from the
constrained version of the function is guaranteed to be within `within_geom`.

Although the unconstrained version of `pp_pinwheel` cannot fail to generate a
geometry, the constrained version may fail to generate if the resulting geometry
is not within `within_geom`. `pp_pinwheel_constr` may retry up to `max_retries`
times to regenerate the displaced geometry upon failure. If `max_retries` is set
to `-1`, an unlimited number of retries is allowed.


## Attribution

The pinwheel technique was described by [Wightman et
al.](http://dx.doi.org/10.1109/CCST.2013.6922079). A constrained version of the
technique was also described in [Harris et al.](https://doi.org/10.2196/54958),
and the unconstrained code is from
https://bitbucket.org/_harris/pinwheelmod/src/master/ .
