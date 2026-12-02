CREATE OR REPLACE FUNCTION dp.pp_rand(
  radius NUMERIC,
  the_geom geometry,
  max_retries INTEGER DEFAULT '-1'::INTEGER
)
 RETURNS geometry
 AS $$
  SELECT dp.pp_donut(0, radius, the_geom, max_retries) AS rand;
 $$ LANGUAGE SQL;
