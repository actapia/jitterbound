CREATE OR REPLACE FUNCTION dp.pp_theta_rand(
  radius NUMERIC,
  the_geom geometry,
  max_retries INTEGER DEFAULT '-1'::INTEGER
)
 RETURNS geometry
 LANGUAGE plpgsql
AS $function$
  DECLARE
    angle_a double precision;
  BEGIN
    angle_a = random()*PI();
    RETURN dp.pp_theta_rand(
    angle_a,
    angle_a + random()*PI(),
    radius,
    the_geom,
    max_retries
    );
  END;
$function$;
