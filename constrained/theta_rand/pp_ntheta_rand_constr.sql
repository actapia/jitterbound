CREATE OR REPLACE FUNCTION dp.pp_ntheta_rand_constr(
  theta_a double precision,
  theta_b double precision,
  radius NUMERIC,
  the_geom geometry,
  within_geom geometry,
  n INTEGER DEFAULT '4'::INTEGER,
  max_retries INTEGER DEFAULT '-1'::INTEGER
)
 RETURNS geometry
 LANGUAGE plpgsql
AS $function$
  DECLARE
    max_dist NUMERIC DEFAULT 0;
    dist NUMERIC;
    theta_rand geometry;
    max_theta_rand geometry;
  BEGIN
    WHILE n > 0 LOOP
      theta_rand = dp.pp_theta_rand_constr(
        theta_a,
        theta_b,
        radius,
        the_geom,
        within_geom,
        max_retries
      );
      IF theta_rand IS NOT NULL THEN
        dist = ST_Distance(theta_rand, the_geom);
        IF dist >= max_dist THEN
          max_dist = dist;
          max_theta_rand = theta_rand;
        END IF;
      END IF;
      n = n - 1;
    END LOOP;
    RETURN max_theta_rand;
  END;
$function$;
