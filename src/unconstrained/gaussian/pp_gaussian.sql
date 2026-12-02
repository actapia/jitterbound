CREATE OR REPLACE FUNCTION dp.pp_gaussian(
  stddev NUMERIC,
  the_geom geometry
)
 RETURNS geometry
 AS $$
  WITH rands AS (
    SELECT normal_rand(1, 0, stddev) AS dx, normal_rand(1, 0, stddev) as dy
  )
  SELECT ST_Translate(the_geom, dx, dy) AS gauss FROM rands;
 $$ LANGUAGE SQL;
