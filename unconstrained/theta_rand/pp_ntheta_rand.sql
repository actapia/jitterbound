CREATE OR REPLACE FUNCTION dp.pp_ntheta_rand(
  radius NUMERIC,
  the_geom geometry,
  n INTEGER DEFAULT '4'::INTEGER,
  max_retries INTEGER DEFAULT '-1'::INTEGER
)
 RETURNS geometry
 AS $$
  SELECT dp.pp_ntheta_rand_constr(radius, the_geom, NULL, n, max_retries) 
  AS theta_rand;
 $$ LANGUAGE SQL;