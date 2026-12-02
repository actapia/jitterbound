CREATE OR REPLACE FUNCTION dp.pp_nrand(
  radius NUMERIC,
  the_geom geometry,
  n INTEGER DEFAULT '4'::INTEGER,
  max_retries INTEGER DEFAULT '-1'::INTEGER
)
 RETURNS geometry
 AS $$
  SELECT dp.pp_ndonut(0, radius, the_geom, n, max_retries) AS rand;
 $$ LANGUAGE SQL;
