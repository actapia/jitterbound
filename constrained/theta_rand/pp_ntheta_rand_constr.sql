CREATE OR REPLACE FUNCTION dp.pp_ntheta_rand_constr(
  radius NUMERIC,
  the_geom geometry,
  within_geom geometry DEFAULT NULL,
  n INTEGER DEFAULT '4'::INTEGER,
  max_retries INTEGER DEFAULT '-1'::INTEGER
)
 RETURNS geometry
 LANGUAGE plpgsql
AS $function$
  DECLARE
    angle_a double precision;
    angle_b double precision;
    theta_rand geometry;
    best_theta_rand geometry;
    retries INTEGER;
    flag BOOLEAN DEFAULT TRUE;
    max_dist NUMERIC;
    new_dist NUMERIC;
  BEGIN
    -- This function cannot rely on pp_theta_rand_constr(NUMERIC, geometry,
    -- geometry, INTEGER) because the same circle sector must be used for each
    -- of the n iterations.
    --
    -- Additionally, it must be possible for this function to retry selecting
    -- the circle sector; otherwise, a bad initial choice of circle sector could
    -- cause all of the retries to be exhausted trying to generate points that
    -- will almost always be outside within_geom. (This could happen if, for
    -- example, the_geom is a point that lies near the boundary of within_geom.)
    --
    -- If this function can retry selecting the circle sector, there is a
    -- question of how retries should be counted. This code opts to count a
    -- retry every time a point is generated and tested unsuccessfully and
    -- allows up to (max_retries * n) retries for consistency with other
    -- functions that both max_retries and n parameters.
    retries = max_retries * n;
    -- First, find an sector for which we can generate at least one point.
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
        flag = retries <> 0;
      END IF;
      IF retries > 0 THEN
        retries = retries - 1;
      END IF;
    END LOOP;
    best_theta_rand = theta_rand;
    IF best_theta_rand IS NOT NULL THEN
      max_dist = ST_Distance(the_geom, best_theta_rand);
    END IF;
    -- Then, find n - 1 more points.
    n = n - 1;
    WHILE n > 0 AND retries <> 0 LOOP
      flag = TRUE;
      WHILE flag LOOP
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
          new_dist = ST_Distance(the_geom, theta_rand);
          IF new_dist >= max_dist THEN
            best_theta_rand = theta_rand;
            max_dist = new_dist;
          END IF;
        ELSE
          flag = retries <> 0;
        END IF;
        IF retries > 0 THEN
          retries = retries - 1;
        END IF;
      END LOOP;
      n = n - 1;
    END LOOP;
    RETURN best_theta_rand;
  END;
$function$