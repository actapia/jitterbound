CREATE OR REPLACE FUNCTION dp.pp_rand_dir_constr(
  radius numeric,
  the_geom geometry,
  within_geom geometry,
  max_retries integer DEFAULT '-1'::integer
)
 RETURNS geometry
 LANGUAGE plpgsql
AS $function$
  DECLARE
    rand_dir geometry;
    flag BOOLEAN DEFAULT TRUE;
  BEGIN
    WHILE flag LOOP
      rand_dir = dp.pp_rand_dir(radius, the_geom);
      IF ST_Within(rand_dir, within_geom) THEN
        flag = FALSE;
      ELSE
        rand_dir = NULL;
        flag = max_retries <> 0;
      END IF;
      IF max_retries > 0 THEN
        max_retries = max_retries - 1;
      END IF;
    END LOOP;
    return rand_dir;
  END
$function$;
