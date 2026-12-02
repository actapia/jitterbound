CREATE OR REPLACE FUNCTION dp.pp_nmix(
  radius NUMERIC,
  the_geom geometry,
  n INTEGER DEFAULT '4'::INTEGER,
  max_retries INTEGER DEFAULT '-1'::INTEGER
)
 RETURNS geometry
 AS $$
  SELECT dp.pp_nmix(
    CAST(trunc(random()*4) AS INTEGER),
    radius,
    the_geom,
    n,
    max_retries
  ) AS nmix;
 $$ LANGUAGE SQL;
