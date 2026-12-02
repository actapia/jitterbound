CREATE OR REPLACE FUNCTION dp.pp_nmix_constr(
  quadrant INTEGER,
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
    pnt geometry;
    multipoint geometry;
  BEGIN
    WHILE n > 0 LOOP
      pnt = dp.pp_theta_rand_constr(
          0.5*PI()*quadrant,
          0.5*PI()*(quadrant+1),
          radius,
          the_geom,
          within_geom,
          max_retries
      );
      IF pnt IS NOT NULL THEN
        IF multipoint IS NULL THEN
          multipoint = pnt;
        ELSE
          multipoint = ST_Union(
            multipoint,
            pnt
          );
        END IF;
      END IF;
      n = n - 1;
    END LOOP;
    IF multipoint IS NULL THEN
      RETURN NULL;
    ELSE
      return ST_Centroid(multipoint);
    END IF;
  END;
$function$;
