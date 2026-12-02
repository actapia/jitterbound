CREATE OR REPLACE FUNCTION dp.pp_rand_dir(
  radius NUMERIC,
  the_geom geometry
)
 RETURNS geometry
 AS $$
  SELECT ST_Project(the_geom, radius, random()*2*PI()) AS rand_dir;
 $$ LANGUAGE SQL;
