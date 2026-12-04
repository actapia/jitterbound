# pp_constr Installation Guide

This guide aims to provide a more thorough explanation of the installation
process for the `pp_constr` PostgreSQL extension than the one provided in the
["Getting Started"](../README.md#getting-started) section of the main README.

If anything in this guide is unclear, or if you are still having difficulty
installing the software after reading the guide, please feel free to ask for
help on the [GitHub Issues
page](https://github.com/actapia/pp_constr_functions/issues).

## Dependencies

This software has the dependencies listed below. In parentheses are the versions
of the software with which `pp_constr` has been tested, but the extension will
likely work on some other versions as well.

* PostgreSQL server (18.6)
* PostGIS (3.6.2)
* tablefunc (1.0)

In order to be useful, the software also requires a database containing point
locations stored as PostGIS `geometry` objects. Additionally, this guide expects
that Git (2.53.0) and GNU Make (4.4.1) are present for downloading and building 
`pp_constr`, respectively.

### Installing dependency packages (Ubuntu)

This section describes how to install the dependencies listed above on Ubuntu.
If you already have the dependencies installed, you can skip this section.

All of the dependencies needed can be installed with APT on Ubuntu 26.04.

```bash
sudo apt install postgresql-18 postgis git make
```

(Note that `tablefunc` is included in the `postgresql-18` package.)

### Creating a database

If you don't already have a database, you will need to create one. To create a
database, you can connect to your PostgreSQL server as an administrator using
your preferred method. For example, you can use the `psql` client from the
terminal. On Ubuntu, you can log in as the `postgres` admin user using the
command below.

```bash
sudo -u postgres psql
```

To create a database named `gisdb`, run

```sql
CREATE DATABASE gisdb;
```

<!-- *Optionally*, you can grant another user permissions on the newly created
database so that you can run the installation as a non-admin user. To give the relevant
permissions to `myusername` on the newly created database, run:

```sql
GRANT ALL PRIVILEGES ON DATABASE "gisdb" TO myusername;
GRANT pg_write_all_data ON DATABASE "gisdb" TO myusername;
GRANT pg_read_all_data ON DATABASE "gisdb" TO myusername;
``` -->

### Installing PostGIS and tablefunc into the database

First, connect to your database. If you followed the instructions for creating a
database above, you can connect to `gisdb`. From `psql`

```sql
\c gisdb
```

Then, install the PostGIS and tablefunc extensions:

```sql
CREATE EXTENSION postgis;
CREATE EXTENSION tablefunc;
```

## Installing pp_constr

First, fetch the code for `pp_constr` from the GitHub repository.

```bash
git clone https://github.com/actapia/pp_constr_functions
```

Then, `cd` into the `src` directory within the repository.

```bash
cd pp_constr_functions/src
```

Build the script using `make`.

```bash
make
```

Install the module so that PostgreSQL can see it.

```bash
sudo make install
```

Finally, connect to your database (e.g., `gisdb`) and run the following to
install `pp_constr` into the database.

```sql
CREATE EXTENSION pp_constr;
```

If the installation succeeded, you should be able to call the
`dp.pp_constr_version` function.

```sql
SELECT dp.pp_constr_version();
```

You should see the version number, e.g. 0.0.1, reported as the result.