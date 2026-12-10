CREATE OR REPLACE FUNCTION dp.pp_square(
  side_length NUMERIC,
  the_geom geometry
)
 RETURNS geometry
 AS $$
  WITH rands AS (
    SELECT random()*side_length - side_length/2 AS dx, 
    random()*side_length - side_length/2 as dy
  )
  SELECT ST_Translate(the_geom, dx, dy) AS square FROM rands;
 $$ LANGUAGE SQL;
