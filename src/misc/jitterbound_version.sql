CREATE OR REPLACE FUNCTION dp.jitterbound_version()
 RETURNS TEXT
 AS $$
  SELECT '0.0.1' AS ext_version;
 $$ LANGUAGE SQL;
