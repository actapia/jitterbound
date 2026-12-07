CREATE OR REPLACE FUNCTION dp.pp_nmix_point(
  quadrant INTEGER,
  radius NUMERIC,
  n INTEGER DEFAULT '4'::INTEGER,
  max_retries INTEGER DEFAULT '-1'::INTEGER
)
 RETURNS geometry
 LANGUAGE plpgsql
AS $function$
  DECLARE
    pnt geometry;
    multipoint geometry;
    origin geometry;
  BEGIN
    origin = ST_MakePoint(0, 0);
    WHILE n > 0 LOOP
      pnt = dp.pp_theta_rand(
          0.5*PI()*quadrant,
          0.5*PI()*(quadrant+1),
          radius,
          origin,
          max_retries
      );
      IF pnt IS NOT NULL THEN
        IF multipoint IS NULL THEN
          multipoint = pnt;
        ELSE
          multipoint = ST_Union(multipoint, pnt);
        END IF;
      END IF;
      n = n - 1;
    END LOOP;
    IF multipoint IS NULL THEN
      return NULL;
    ELSE
      return ST_Centroid(multipoint);
    END IF;
  END;
$function$;
