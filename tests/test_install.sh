#!/usr//bin/env bash
branch="main"
if [ "$#" -gt 2 ]; then
    >&2 echo "This script accepts at most one argument."
    exit 1
fi
if [ "$#" -eq 1 ]; then
    branch="$1"
fi
if ! which sudo; then
    apt update
    apt install sudo
fi
set -e
sudo apt update
sudo NEEDRESTART_MODE=a apt install -y postgresql postgis git make
sudo service postgresql restart
sudo -u postgres psql <<EOF 
CREATE DATABASE gisdb;
\c gisdb
CREATE EXTENSION postgis;
CREATE EXTENSION tablefunc;
EOF
if [[ -v GH_TOKEN ]]; then
    url="https://oauth2:$GH_TOKEN@github.com/actapia/jitterbound"
else
    url="https://github.com/actapia/jitterbound"
fi
git clone -b "$branch" "$url"
cd jitterbound/src
make
sudo make install
sudo -u postgres psql <<EOF
\c gisdb
CREATE EXTENSION jitterbound;
SELECT dp.jitterbound_version();
EOF
