CREATE OR REPLACE FUNCTION dp.pp_theta_rand(
  radius NUMERIC,
  the_geom geometry,
  max_retries INTEGER DEFAULT '-1'::INTEGER
)
 RETURNS geometry
 AS $$
  SELECT dp.pp_theta_rand_constr(radius, the_geom, NULL, max_retries) 
  AS theta_rand;
 $$ LANGUAGE SQL;