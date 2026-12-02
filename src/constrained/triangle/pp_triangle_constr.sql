CREATE OR REPLACE FUNCTION dp.pp_triangle_constr(
  inner_radius NUMERIC,
  outer_radius NUMERIC,
  the_geom geometry,
  within_geom geometry,
  max_retries integer DEFAULT '-1'::integer
)
 RETURNS geometry
 LANGUAGE plpgsql
AS $function$
  DECLARE
    tri geometry;
    flag BOOLEAN DEFAULT TRUE;
  BEGIN
    WHILE flag LOOP
      tri = dp.pp_triangle(inner_radius, outer_radius, the_geom);
      IF tri IS NOT NULL THEN
        IF ST_Within(tri, within_geom) THEN
          flag = FALSE;
        ELSE
          tri = NULL;
          flag = max_retries <> 0;
        END IF;
      END IF;
      IF max_retries > 0 THEN
        max_retries = max_retries - 1;
      END IF;
    END LOOP;
    return tri;
  END
$function$;
