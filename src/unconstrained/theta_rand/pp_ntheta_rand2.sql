CREATE OR REPLACE FUNCTION dp.pp_ntheta_rand(
  radius NUMERIC,
  the_geom geometry,
  n INTEGER DEFAULT '4'::INTEGER,
  max_retries INTEGER DEFAULT '-1'::INTEGER
)
 RETURNS geometry
 LANGUAGE plpgsql
AS $function$
  DECLARE
    angle_a double precision;
  BEGIN
    angle_a = random()*PI();
    RETURN dp.pp_ntheta_rand(
      angle_a,
      angle_a + random()*PI(),
      radius,
      the_geom,
      n,
      max_retries
    );
  END;
$function$;
