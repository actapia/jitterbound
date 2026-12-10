CREATE OR REPLACE FUNCTION dp.pp_ndispersion_constr(
  first_radius NUMERIC,
  second_radius NUMERIC,
  the_geom geometry,
  within_geom geometry,
  n INTEGER DEFAULT '4'::INTEGER,
  max_retries INTEGER DEFAULT '-1'::INTEGER
)
 RETURNS geometry
 LANGUAGE plpgsql
AS $function$
  DECLARE
    initial geometry;
    best_initial geometry;
    m INTEGER;
    disp geometry;
    best_disp geometry;
    retries INTEGER;
    flag BOOLEAN DEFAULT TRUE;
    outer_flag BOOLEAN DEFAULT TRUE;
    max_dist NUMERIC DEFAULT '0'::NUMERIC;
    new_dist NUMERIC;
  BEGIN
    IF the_geom IS NULL THEN
      RETURN NULL;
    END IF;
    retries = 2 * max_retries * n;
    WHILE outer_flag LOOP
      -- By the end of this loop, we should have succeeded at generating an
      -- outer point at least once, meaning that it is possible to generate such
      -- points.
      m = n;
      WHILE m > 0 AND retries <> 0 LOOP
        flag = TRUE;
        WHILE flag LOOP
          initial = dp.pp_rand(
            first_radius,
            the_geom,
            0
          );
          IF initial IS NOT NULL THEN
            flag = FALSE;
            new_dist = ST_Distance(the_geom, initial);
            IF new_dist >= max_dist THEN
              max_dist = new_dist;
              best_initial = initial;
            END IF;
          ELSE
            flag = retries <> 0;
          END IF;
          IF retries > 0 THEN
            retries = retries - 1;
          END IF;
        END LOOP;
        m = m - 1;
      END LOOP;
      IF best_initial IS NULL THEN
        disp = NULL;
      ELSE
        disp = dp.pp_rand_constr(
          second_radius,
          best_initial,
          within_geom,
          0
        );
      END IF;
      IF disp IS NOT NULL THEN
        outer_flag = FALSE;
      ELSE
        outer_flag = retries <> 0;
      END IF;
    END LOOP;
    -- IF best_initial IS NULL THEN
    --   RETURN NULL;
    -- END IF;
    best_disp = disp;
    IF best_disp IS NOT NULL THEN
      max_dist = ST_Distance(the_geom, best_disp);
    END IF;
    -- Then, find n - 1 more points.
    n = n - 1;
    WHILE n > 0 AND retries <> 0 LOOP
      flag = TRUE;
      WHILE flag LOOP
        disp = dp.pp_rand_constr(
          second_radius,
          best_initial,
          within_geom,
          0
        );
        IF disp IS NOT NULL THEN
          flag = FALSE;
          new_dist = ST_Distance(the_geom, disp);
          IF new_dist >= max_dist THEN
            best_disp = disp;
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
    RETURN best_disp;
  END;
$function$;
