CREATE OR REPLACE FUNCTION dp.pp_square_constr(
  side_length NUMERIC,
  the_geom geometry,
  within_geom geometry,
  max_retries integer DEFAULT '-1'::integer
)
 RETURNS geometry
 LANGUAGE plpgsql
AS $function$
  DECLARE
    square geometry;
    flag BOOLEAN DEFAULT TRUE;
  BEGIN
    WHILE flag LOOP
      square = dp.pp_square(side_length, the_geom);
      IF square IS NOT NULL THEN
        IF ST_Within(square, within_geom) THEN
          flag = FALSE;
        ELSE
          square = NULL;
          flag = max_retries <> 0;
        END IF;
      END IF;
      IF max_retries > 0 THEN
        max_retries = max_retries - 1;
      END IF;
    END LOOP;
    return square;
  END
$function$;
