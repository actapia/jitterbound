CREATE OR REPLACE FUNCTION dp.pp_theta_rand_constr(
  radius NUMERIC,
  the_geom geometry,
  within_geom geometry DEFAULT NULL,
  max_retries INTEGER DEFAULT '-1'::INTEGER
)
 RETURNS geometry
 LANGUAGE plpgsql
AS $function$
  DECLARE
    angle_a double precision;
    angle_b double precision;
    theta_rand geometry;
    flag BOOLEAN DEFAULT TRUE;
  BEGIN
    WHILE flag LOOP
      angle_a = random()*PI();
      angle_b = angle_a + random()*PI();
      theta_rand = dp.pp_theta_rand_constr(
        angle_a,
        angle_b,
        radius,
        the_geom,
        within_geom,
        0
      );
      IF theta_rand IS NOT NULL THEN
        flag = FALSE;
      ELSE
        flag = max_retries <> 0;
      END IF;
      IF max_retries > 0 THEN
        max_retries = max_retries - 1;
      END IF;
    END LOOP;
    RETURN theta_rand;
  END;
$function$