CREATE OR REPLACE FUNCTION dp.pp_donut(
  inner_radius NUMERIC,
  outer_radius NUMERIC,
  the_geom geometry,
  max_retries INTEGER DEFAULT '-1'::INTEGER
)
 RETURNS geometry
 AS $$
  SELECT dp.pp_donut_constr(inner_radius, outer_radius, the_geom, NULL, max_retries) AS donut;
 $$ LANGUAGE SQL;