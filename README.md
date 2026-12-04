# pp_constr

This is the repository for `pp_constr`, a PostgreSQL extension for applying
point-based location obfuscation functions ("jitter") using
[PostGIS](https://postgis.net/), with the option to constrain obfuscated points
to a bounding polygon. `pp_constr` enables protection of individuals' privacy
while retaining the usefulness of point data, allowing for analyses (such as
clustering) that would not be practical with aggregated data.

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
CREATE EXTENSION pp_constr;
```

In the `psql` client, you can then list the available functions with

```sql
\dx+ pp_constr
```

For more complete instructions on installing `pp_constr`, see the [Installation
Guide](docs/installation.md).

## Method families implemented

* [Random displacement within a circle](docs/functions/pp_rand.md) (`rand`)
* Random direction (`rand_dir`)
* Donut (`donut`)
* Gaussian displacement (`gaussian`)
* Radial Gaussian displacement (`radial_gaussian`)
* Pinwheel (`pinwheel`)
* Theta-Rand (`theta_rand`)
* NMix (`nmix`)
* [Dispersion](docs/functions/pp_dispersion.md) (`dispersion`)
* Triangular displacement (`traingle`)