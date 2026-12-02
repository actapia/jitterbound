CREATE OR REPLACE FUNCTION dp.pp_rand_constr(
  radius NUMERIC,
  the_geom geometry,
  within_geom geometry,
  max_retries INTEGER DEFAULT '-1'::INTEGER
)
 RETURNS geometry
 AS $$
  SELECT dp.pp_donut_constr(0, radius, the_geom, within_geom, max_retries) 
  AS rand;
 $$ LANGUAGE SQL;
