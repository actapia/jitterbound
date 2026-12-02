CREATE OR REPLACE FUNCTION dp.pp_ndispersion(
  first_radius NUMERIC,
  second_radius NUMERIC,
  the_geom geometry,
  n INTEGER DEFAULT '4'::INTEGER,
  max_retries INTEGER DEFAULT '-1'::INTEGER
)
 RETURNS geometry
 LANGUAGE plpgsql
AS $function$
  DECLARE
    max_dist NUMERIC DEFAULT 0;
    dist NUMERIC;
    disp geometry;
    max_disp geometry;
    initial geometry;
  BEGIN
    initial = dp.pp_nrand(
      first_radius,
      the_geom,
      n,
      max_retries
    );
    WHILE n > 0 LOOP
      disp = dp.pp_rand(
        second_radius,
        initial,
        max_retries
      );
      IF disp IS NOT NULL THEN
        dist = ST_Distance(disp, the_geom);
        IF dist >= max_dist THEN
          max_dist = dist;
          max_disp = disp;
        END IF;
      END IF;
      n = n - 1;
    END LOOP;
    RETURN max_disp;
  END;
$function$;
