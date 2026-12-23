# Jitterbound

This is the repository for Jitterbound, a PostgreSQL extension for applying
point-based location obfuscation functions ("jitter") using
[PostGIS](https://postgis.net/), with the option to constrain obfuscated points
to a bounding polygon. Jitterbound enables protection of individuals' privacy
while retaining the usefulness of point data, allowing for analyses (such as
clustering) that would not be practical with aggregated data.

Jitterbound provides documentation viewable directly from this repository, but
documentation is also available in the form of a searchable [GitHub
site](https://actapia.github.io/jitterbound).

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
[`jitterbound_version`](docs/functions/jitterbound_version.md) function.

```sql
SELECT dp.jitterbound_version();
```

In the `psql` client, you can also list the available functions with

```sql
\dx+ jitterbound
```

For more complete instructions on installing `pp_constr`, see the [Installation
Guide](docs/installation.md).

Then, once you have Jitterbound installed, you may want to follow the
[Jitterbound and Geopandas tutorial](docs/tutorial/geopandas_tutorial.ipynb) for
an explanation and example of how to use Jitterbound.

## Method gallery

<table style="text-align: center; table-layout: fixed;">
    <tr>
        <td  style="min-width: 100px">
            <img alt="Dispersion" src="docs/functions/images/dispersion.png" width="100px" height="100px">
            <br>
            <a href="docs/functions/pp_dispersion.md">pp_dispersion</a>
        </td>
        <td style="min-width: 100px">
            <img alt="Donut" src="docs/functions/images/donut.png" width="100px" height="100px">
            <br>
            <a href="docs/functions/pp_donut.md">pp_donut</a>
        </td>
        <td style="min-width: 100px">
            <img alt="Gaussian displacement" src="docs/functions/images/gaussian.png" width="100px" height="100px">
            <br>
            <a href="docs/functions/pp_gaussian.md">pp_gaussian</a>
        </td>
        <td style="min-width: 100px">
            <img alt="NDispersion" src="docs/functions/images/ndispersion.png" width="100px" height="100px">
            <br>
            <a href="docs/functions/pp_ndispersion.md">pp_ndispersion</a>
        </td>
        <td style="min-width: 100px">
            <img alt="NDonut" src="docs/functions/images/ndonut.png" width="100px" height="100px">
            <br>
            <a href="docs/functions/pp_ndonut.md">pp_ndonut</a>
        </td>
    </tr>
    <tr>
        <td style="min-width: 100px">
            <img alt="NMix" src="docs/functions/images/nmix.png" width="100px" height="100px">
            <br>
            <a href="docs/functions/pp_nmix.md">pp_nmix</a>
        </td>
        <td style="min-width: 100px">
            <img alt="NRand" src="docs/functions/images/nrand.png" width="100px" height="100px">
            <br>
            <a href="docs/functions/pp_nrand.md">pp_nrand</a>
        </td>
        <td style="min-width: 100px">
            <img alt="NTheta-Rand" src="docs/functions/images/ntheta_rand.png" width="100px" height="100px">
            <br>
            <a href="docs/functions/pp_ntheta_rand.md">pp_ntheta_rand</a>
        </td>
        <td style="min-width: 100px">
            <img alt="Pinwheel" src="docs/functions/images/pinwheel.png" width="100px" height="100px">
            <br>
            <a href="docs/functions/pp_pinwheel.md">pp_pinwheel</a>
        </td>
        <td style="min-width: 100px">
            <img alt="Radial Gaussian displacement" src="docs/functions/images/radial_gaussian.png" width="100px" height="100px">
            <br>
            <a href="docs/functions/pp_radial_gaussian.md">pp_radial_gaussian</a>
        </td>
    </tr>
    <tr>
        <td style="min-width: 100px">
            <img alt="Random direction" src="docs/functions/images/rand_dir.png" width="100px" height="100px">
            <br>
            <a href="docs/functions/pp_rand_dir.md">pp_rand_dir</a>
        </td>
        <td style="min-width: 100px">
            <img alt="Random displacement within a circle" src="docs/functions/images/rand.png" width="100px" height="100px">
            <br>
            <a href="docs/functions/pp_rand.md">pp_rand</a>
        </td>
        <td style="min-width: 100px">
            <img alt="Square displacement" src="docs/functions/images/square.png" width="100px" height="100px">
            <br>
            <a href="docs/functions/pp_square.md">pp_square</a>
        </td>
        <td style="min-width: 100px">
            <img alt="Theta-rand" src="docs/functions/images/theta_rand.png" width="100px" height="100px">
            <br>
            <a href="docs/functions/pp_theta_rand.md">pp_theta_rand</a>
        </td>
        <td style="min-width: 100px">
            <img alt="Triangular displacaement" src="docs/functions/images/triangle.png" width="100px" height="100px">
            <br>
            <a href="docs/functions/pp_triangle.md">pp_triangle</a>
        </td>
    </tr>
</table>
