CREATE OR REPLACE FUNCTION dp.pp_theta_rand_constr(
  theta_a double precision,
  theta_b double precision,
  radius NUMERIC,
  the_geom geometry,
  within_geom geometry,
  max_retries integer DEFAULT '-1'::integer
)
 RETURNS geometry
 LANGUAGE plpgsql
AS $function$
  DECLARE
    theta_rand geometry;
    flag BOOLEAN DEFAULT TRUE;
  BEGIN
    WHILE flag LOOP
      theta_rand = dp.pp_theta_rand(theta_a, theta_b, radius, the_geom, 0);
      IF theta_rand IS NOT NULL THEN
        IF ST_Within(theta_rand, within_geom) THEN
          flag = FALSE;
        ELSE
          theta_rand = NULL;
          flag = max_retries <> 0;
        END IF;
      END IF;
      IF max_retries > 0 THEN
        max_retries = max_retries - 1;
      END IF;
    END LOOP;
    return theta_rand;
  END
$function$;
