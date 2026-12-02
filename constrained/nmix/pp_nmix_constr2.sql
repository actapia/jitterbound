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
    quadrant INTEGER;
    pnt geometry;
    multipoint geometry;
    retries INTEGER;
    flag BOOLEAN DEFAULT TRUE;
  BEGIN
    retries = max_retries * n;
    WHILE flag LOOP
      quadrant = trunc(random()*4);
      multipoint = dp.pp_nmix_constr(
        quadrant,
        radius,
        the_geom,
        within_geom,
        1,
        0
      );
      IF multipoint IS NOT NULL THEN
        flag = FALSE;
      ELSE
        flag = retries <> 0;
      END IF;
      IF retries > 0 THEN
        retries = retries - 1;
      END IF;
    END LOOP;
    n = n - 1;
    WHILE n > 0 AND retries <> 0 LOOP
      flag = TRUE;
      WHILE flag LOOP
        pnt = dp.pp_nmix_constr(
          quadrant,
          radius,
          the_geom,
          within_geom,
          1,
          0
        );
        IF pnt IS NOT NULL THEN
          flag = FALSE;
          multipoint = ST_Union(multipoint, pnt);
        ELSE
          flag = retries <> 0;
        END IF;
        IF retries > 0 THEN
          retries = retries - 1;
        END IF;
      END LOOP;
      n = n - 1;
    END LOOP;
    IF multipoint IS NULL THEN
      RETURN NULL;
    ELSE
      RETURN ST_Centroid(multipoint);
    END IF;
  END;
$function$;
