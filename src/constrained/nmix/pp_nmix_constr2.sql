CREATE OR REPLACE FUNCTION dp.pp_nmix_constr(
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
    flag BOOLEAN DEFAULT TRUE;
    centroid geometry;
    translated geometry;
    retries INTEGER;
    m INTEGER;
    quadrant INTEGER;
  BEGIN
    IF the_geom IS NULL THEN
      RETURN NULL;
    END IF;
    retries = max_retries * n;
    WHILE flag LOOP
      multipoint = NULL;
      WHILE multipoint IS NULL AND retries <> 0 LOOP
        quadrant = trunc(random()*4);
        pnt = dp.pp_nmix_point(
          quadrant,
          radius,
          1,
          0
        );
        IF pnt IS NOT NULL THEN
          multipoint = pnt;
        END IF;
        IF retries > 0 THEN
          retries = retries - 1;
        END IF;
      END LOOP;
      IF multipoint IS NULL THEN
        -- Ran out of retries.
        RETURN NULL;
      END IF;
      m = n - 1;
      WHILE m > 0 AND retries <> 0 LOOP
        pnt = dp.pp_nmix_point(
          quadrant,
          radius,
          1,
          0
        );
        IF pnt IS NOT NULL THEN
          multipoint = ST_Union(
            multipoint,
            pnt
          );
          m = m - 1;
        END IF;
        IF retries > 0 THEN
          retries = retries - 1;
        END IF;
      END LOOP;
      IF m > 0 THEN
        -- Ran out of retries.
        RETURN NULL;
      END IF;
      centroid = ST_Centroid(multipoint);
      translated = ST_Translate(the_geom, ST_X(centroid), ST_Y(centroid));
      IF ST_Within(translated, within_geom) THEN
        flag = FALSE;
      ELSE
        translated = NULL;
        IF retries > 0 THEN
          retries = retries - 1;
        END IF;
        flag = retries <> 0;
      END IF;
    END LOOP;
    RETURN translated;
  END;
$function$;
