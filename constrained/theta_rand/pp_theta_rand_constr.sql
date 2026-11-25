CREATE OR REPLACE FUNCTION dp.pp_theta_rand_constr(
  theta_a double precision,
  theta_b double precision,
  radius NUMERIC,
  the_geom geometry,
  within_geom geometry DEFAULT NULL,
  max_retries INTEGER DEFAULT '-1'::INTEGER
)
 RETURNS geometry
 LANGUAGE plpgsql
AS $function$
  DECLARE
    dx NUMERIC;
    dy NUMERIC;
    dist float;
    angle float;
    flag BOOLEAN DEFAULT TRUE;
    origin geometry;
    unit_x geometry;
    theta_rand geometry;
  BEGIN
    origin = ST_MakePoint(0, 0);
    unit_x = ST_MakePoint(1, 0);
    WHILE flag LOOP
      dx = 2*random()*radius - radius;
      dy = 2*random()*radius - radius;
      dist = ST_Distance(ST_MakePoint(dx, dy), origin);
      angle = ST_Angle(ST_MakePoint(dx, dy), origin, unit_x);
      IF dist <= radius AND angle <= theta_b AND angle >= theta_a THEN
        theta_rand = ST_Translate(the_geom, dx, dy);
        IF within_geom IS NULL THEN
          flag = FALSE;
        ELSE 
          IF ST_Within(theta_rand, within_geom) THEN
            flag = FALSE;
          ELSE
            theta_rand = NULL;
            flag = max_retries <> 0;
          END IF;
        END IF;
      END IF;
      IF max_retries > 0 THEN
        max_retries = max_retries - 1;
      END IF;
    END LOOP;
    RETURN theta_rand;
  END;
$function$