CREATE OR REPLACE FUNCTION dp.pp_donut(
  inner_radius NUMERIC,
  outer_radius NUMERIC,
  the_geom geometry,
  max_retries INTEGER DEFAULT '-1'::INTEGER
)
 RETURNS geometry
 LANGUAGE plpgsql
AS $function$
  DECLARE
    dx NUMERIC;
    dy NUMERIC;
    dist NUMERIC;
    flag BOOLEAN DEFAULT TRUE;
    origin geometry;
    donut geometry;
  BEGIN
    origin = ST_MakePoint(0, 0);
    WHILE flag LOOP
      dx = 2*random()*outer_radius - outer_radius;
      dy = 2*random()*outer_radius - outer_radius;
      dist = ST_Distance(ST_MakePoint(dx, dy), origin);
      IF dist <= outer_radius AND dist >= inner_radius THEN
        donut = ST_Translate(the_geom, dx, dy);
        flag = FALSE;
      END IF;
      IF max_retries > 0 THEN
        max_retries = max_retries - 1;
      END IF;
    END LOOP;
    RETURN donut;
  END;
$function$;
