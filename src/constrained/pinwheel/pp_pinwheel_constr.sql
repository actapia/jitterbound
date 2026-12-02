CREATE OR REPLACE FUNCTION dp.pp_pinwheel_constr(
  theta numeric,
  radius numeric,
  the_geom geometry,
  within_geom geometry,
  max_retries integer DEFAULT '-1'::integer
)
 RETURNS geometry
 LANGUAGE plpgsql
AS $function$
  DECLARE
    pinwheel geometry;
    pw_flag BOOLEAN DEFAULT TRUE;
  BEGIN
    WHILE pw_flag LOOP
      pinwheel = dp.pp_pinwheel(theta, radius, the_geom);
      IF ST_Within(pinwheel, within_geom) THEN
        pw_flag = FALSE;
      ELSE
        pinwheel = NULL;
        pw_flag = max_retries <> 0;
      END IF;
      IF max_retries > 0 THEN
        max_retries = max_retries - 1;
      END IF;
    END LOOP;
    return pinwheel;
  END
$function$;
