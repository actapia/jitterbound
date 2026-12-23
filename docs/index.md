# Jitterbound

This is the site for Jitterbound, a PostgreSQL extension for applying
point-based location obfuscation functions ("jitter") using
[PostGIS](https://postgis.net/), with the option to constrain obfuscated points
to a bounding polygon. Jitterbound enables protection of individuals' privacy
while retaining the usefulness of point data, allowing for analyses (such as
clustering) that would not be practical with aggregated data.

This site provides searchable documentation for all Jitterbound functions.
Additionally, a [gallery of function distributions](#method-gallery) is provided
below. It provides links to relevant function documentation, making it easier
to find the function for the obfuscation method you want to use.

## Getting started

Download this repository on the system hosting the PostgreSQL cluster and run
the following commands from the `src` directory of the repository:

```bash
cd src
make
sudo make install
```

Then, when connected to your database with PostGIS and `tablefunc` installed,
run

```sql
CREATE EXTENSION jitterbound;
```

To check that Jitterbound has been installed, run the
[`jitterbound_version`](functions/jitterbound_version.md) function.

```sql
SELECT dp.jitterbound_version();
```

In the `psql` client, you can then list the available functions with

```sql
\dx+ jitterbound
```

For more complete instructions on installing `pp_constr`, see the [Installation
Guide](installation.md).

Then, once you have Jitterbound installed, you may want to follow the
[Jitterbound and Geopandas tutorial](tutorial/geopandas_tutorial.ipynb) for an
explanation and example of how to use Jitterbound.

## Method gallery

<table style="text-align: center; table-layout: fixed;">
    <tr>
        <td  style="min-width: 100px">
            <img alt="Dispersion" src="functions/images/dispersion.png" width="100px" height="100px">
            <br>
            <a href="functions/pp_dispersion.html">pp_dispersion</a>
        </td>
        <td style="min-width: 100px">
            <img alt="Donut" src="functions/images/donut.png" width="100px" height="100px">
            <br>
            <a href="functions/pp_donut.html">pp_donut</a>
        </td>
        <td style="min-width: 100px">
            <img alt="Gaussian displacement" src="functions/images/gaussian.png" width="100px" height="100px">
            <br>
            <a href="functions/pp_gaussian.html">pp_gaussian</a>
        </td>
        <td style="min-width: 100px">
            <img alt="NDispersion" src="functions/images/ndispersion.png" width="100px" height="100px">
            <br>
            <a href="functions/pp_ndispersion.html">pp_ndispersion</a>
        </td>
        <td style="min-width: 100px">
            <img alt="NDonut" src="functions/images/ndonut.png" width="100px" height="100px">
            <br>
            <a href="functions/pp_ndonut.html">pp_ndonut</a>
        </td>
    </tr>
    <tr>
        <td style="min-width: 100px">
            <img alt="NMix" src="functions/images/nmix.png" width="100px" height="100px">
            <br>
            <a href="functions/pp_nmix.html">pp_nmix</a>
        </td>
        <td style="min-width: 100px">
            <img alt="NRand" src="functions/images/nrand.png" width="100px" height="100px">
            <br>
            <a href="functions/pp_nrand.html">pp_nrand</a>
        </td>
        <td style="min-width: 100px">
            <img alt="NTheta-Rand" src="functions/images/ntheta_rand.png" width="100px" height="100px">
            <br>
            <a href="functions/pp_ntheta_rand.html">pp_ntheta_rand</a>
        </td>
        <td style="min-width: 100px">
            <img alt="Pinwheel" src="functions/images/pinwheel.png" width="100px" height="100px">
            <br>
            <a href="functions/pp_pinwheel.html">pp_pinwheel</a>
        </td>
        <td style="min-width: 100px">
            <img alt="Radial Gaussian displacement" src="functions/images/radial_gaussian.png" width="100px" height="100px">
            <br>
            <a href="functions/pp_radial_gaussian.html">pp_radial_gaussian</a>
        </td>
    </tr>
    <tr>
        <td style="min-width: 100px">
            <img alt="Random direction" src="functions/images/rand_dir.png" width="100px" height="100px">
            <br>
            <a href="functions/pp_rand_dir.html">pp_rand_dir</a>
        </td>
        <td style="min-width: 100px">
            <img alt="Random displacement within a circle" src="functions/images/rand.png" width="100px" height="100px">
            <br>
            <a href="functions/pp_rand.html">pp_rand</a>
        </td>
        <td style="min-width: 100px">
            <img alt="Square displacement" src="functions/images/square.png" width="100px" height="100px">
            <br>
            <a href="functions/pp_square.html">pp_square</a>
        </td>
        <td style="min-width: 100px">
            <img alt="Theta-rand" src="functions/images/theta_rand.png" width="100px" height="100px">
            <br>
            <a href="functions/pp_theta_rand.html">pp_theta_rand</a>
        </td>
        <td style="min-width: 100px">
            <img alt="Triangular displacaement" src="functions/images/triangle.png" width="100px" height="100px">
            <br>
            <a href="functions/pp_triangle.html">pp_triangle</a>
        </td>
    </tr>
</table>
