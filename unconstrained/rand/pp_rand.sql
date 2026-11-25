CREATE OR REPLACE FUNCTION dp.pp_rand(
  radius NUMERIC,
  the_geom geometry,
  max_retries INTEGER DEFAULT '-1'::INTEGER
)
 RETURNS geometry
 AS $$
  SELECT dp.pp_rand_constr(radius, the_geom, NULL, max_retries) AS rand;
 $$ LANGUAGE SQL;