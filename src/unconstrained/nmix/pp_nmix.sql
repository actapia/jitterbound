CREATE OR REPLACE FUNCTION dp.pp_nmix(
  quadrant INTEGER,
  radius NUMERIC,
  the_geom geometry,
  n INTEGER DEFAULT '4'::INTEGER,
  max_retries INTEGER DEFAULT '-1'::INTEGER
)
 RETURNS geometry
 AS $$
  WITH pnt AS (
    SELECT dp.pp_nmix_point(
      quadrant,
      radius,
      n,
      max_retries
    ) AS pnt
  )
  SELECT ST_Translate(
    the_geom,
    ST_X(pnt.pnt),
    ST_Y(pnt.pnt)
  ) AS nmix FROM pnt ;
 $$ LANGUAGE SQL;
