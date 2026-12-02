CREATE OR REPLACE FUNCTION dp.pp_radial_gaussian_constr(
  mean NUMERIC,
  stddev NUMERIC,
  the_geom geometry,
  within_geom geometry,
  max_retries integer DEFAULT '-1'::integer
)
 RETURNS geometry
 LANGUAGE plpgsql
AS $function$
  DECLARE
    gauss geometry;
    flag BOOLEAN DEFAULT TRUE;
  BEGIN
    WHILE flag LOOP
      gauss = dp.pp_radial_gaussian(mean, stddev, the_geom);
      IF gauss IS NOT NULL THEN
        IF ST_Within(gauss, within_geom) THEN
          flag = FALSE;
        ELSE
          gauss = NULL;
          flag = max_retries <> 0;
        END IF;
      END IF;
      IF max_retries > 0 THEN
        max_retries = max_retries - 1;
      END IF;
    END LOOP;
    return gauss;
  END
$function$;
