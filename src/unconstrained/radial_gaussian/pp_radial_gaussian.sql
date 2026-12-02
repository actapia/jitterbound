CREATE OR REPLACE FUNCTION dp.pp_radial_gaussian(
  mean NUMERIC,
  stddev NUMERIC,
  the_geom geometry
)
 RETURNS geometry
 AS $$
  WITH rands AS (
    SELECT normal_rand(1, mean, stddev) AS radius, 
           random()*PI()*2 as angle
  )
  SELECT ST_Project(the_geom, radius, angle) AS gauss FROM rands;
 $$ LANGUAGE SQL;
