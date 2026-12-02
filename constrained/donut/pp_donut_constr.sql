CREATE OR REPLACE FUNCTION dp.pp_donut_constr(
  inner_radius NUMERIC,
  outer_radius NUMERIC,
  the_geom geometry,
  within_geom geometry,
  max_retries integer DEFAULT '-1'::integer
)
 RETURNS geometry
 LANGUAGE plpgsql
AS $function$
  DECLARE
    donut geometry;
    flag BOOLEAN DEFAULT TRUE;
  BEGIN
    WHILE flag LOOP
      donut = dp.pp_donut(inner_radius, outer_radius, the_geom, 0);
      IF donut IS NOT NULL THEN
        IF ST_Within(donut, within_geom) THEN
          flag = FALSE;
        ELSE
          donut = NULL;
          flag = max_retries <> 0;
        END IF;
      END IF;
      IF max_retries > 0 THEN
        max_retries = max_retries - 1;
      END IF;
    END LOOP;
    return donut;
  END
$function$;
