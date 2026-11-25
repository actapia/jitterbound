CREATE OR REPLACE FUNCTION dp.pp_ndonut(
  inner_radius NUMERIC,
  outer_radius NUMERIC,
  the_geom geometry,
  n INTEGER DEFAULT '4'::INTEGER,
  max_retries INTEGER DEFAULT '-1'::INTEGER
)
 RETURNS geometry
 AS $$
  SELECT dp.pp_ndonut_constr(inner_radius, outer_radius, the_geom, NULL, n, max_retries) AS donut;
 $$ LANGUAGE SQL;