CREATE OR REPLACE FUNCTION dp.pp_ndonut_constr(
  inner_radius NUMERIC,
  outer_radius NUMERIC,
  the_geom geometry,
  within_geom geometry DEFAULT NULL,
  n INTEGER DEFAULT '4'::INTEGER,
  max_retries INTEGER DEFAULT '-1'::INTEGER
)
 RETURNS geometry
 LANGUAGE plpgsql
AS $function$
  DECLARE
    max_dist NUMERIC DEFAULT 0;
    dist NUMERIC;
    donut geometry;
    max_donut geometry;
  BEGIN
    WHILE n > 0 LOOP
      donut = dp.pp_donut_constr(
        inner_radius,
        outer_radius,
        the_geom,
        within_geom,
        max_retries
      );
      IF donut IS NOT NULL THEN
        dist = ST_Distance(donut, the_geom);
        IF dist >= max_dist THEN
          max_dist = dist;
          max_donut = donut;
        END IF;
      END IF;
      n = n - 1;
    END LOOP;
    RETURN max_donut;
  END;
$function$