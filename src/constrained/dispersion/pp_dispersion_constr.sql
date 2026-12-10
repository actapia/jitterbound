CREATE OR REPLACE FUNCTION dp.pp_dispersion_constr(
  first_radius NUMERIC,
  second_radius NUMERIC,
  the_geom geometry,
  within_geom geometry,
  max_retries integer DEFAULT '-1'::integer
)
 RETURNS geometry
 LANGUAGE plpgsql
AS $function$
  DECLARE
    disp geometry;
    flag BOOLEAN DEFAULT TRUE;
  BEGIN
    max_retries = max_retries * 2;
    WHILE flag LOOP
      disp = dp.pp_dispersion(first_radius, second_radius, the_geom, 0);
      IF disp IS NOT NULL THEN
        IF ST_Within(disp, within_geom) THEN
          flag = FALSE;
        ELSE
          disp = NULL;
          flag = max_retries <> 0;
        END IF;
      END IF;
      IF max_retries > 0 THEN
        max_retries = max_retries - 1;
      END IF;
    END LOOP;
    return disp;
  END
$function$;
