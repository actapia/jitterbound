CREATE OR REPLACE FUNCTION dp.pp_dispersion(
  first_radius NUMERIC,
  second_radius NUMERIC,
  the_geom geometry,
  max_retries INTEGER DEFAULT '-1'::INTEGER
)
 RETURNS geometry
 AS $$
  SELECT dp.pp_rand(
    second_radius, 
    dp.pp_rand(
      first_radius,
      the_geom,
      max_retries
    ),
    max_retries
  )
  AS dispersion;
 $$ LANGUAGE SQL;
