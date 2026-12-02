CREATE OR REPLACE FUNCTION dp.pp_nrand_constr(
  radius NUMERIC,
  the_geom geometry,
  within_geom geometry,
  n INTEGER DEFAULT '4'::INTEGER,
  max_retries INTEGER DEFAULT '-1'::INTEGER
)
 RETURNS geometry
 AS $$
  SELECT dp.pp_ndonut_constr(0, radius, the_geom, within_geom, n, max_retries) 
  AS rand;
 $$ LANGUAGE SQL;
