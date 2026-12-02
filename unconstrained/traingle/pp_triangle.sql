CREATE OR REPLACE FUNCTION dp.pp_triangle(
  inner_radius NUMERIC,
  outer_radius NUMERIC,
  the_geom geometry
)
 RETURNS geometry
 LANGUAGE plpgsql
AS $function$
  DECLARE
    x NUMERIC;
    y NUMERIC;
    r NUMERIC;
    xsq NUMERIC;
    rsq NUMERIC;
    ysq NUMERIC;
  BEGIN
    r = random()*(outer_radius - inner_radius) + inner_radius;
    rsq = r * r;
    xsq = random()*GREATEST(rsq - 2, 0) + 1;
    ysq = GREATEST(rsq - xsq, 0);
    x = sqrt(xsq);
    y = sqrt(ysq);
    IF MOD(r, 2) >= 1 THEN
      x = -x;
    END IF;
    IF random() < 0.5 THEN
      y = -y;
    END IF;
    RETURN ST_Translate(the_geom, x, y);
  END
$function$;
