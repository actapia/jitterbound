import argparse
import unittest
import math

import sqlalchemy
import pandas as pd

from sqlalchemy import text

function_test_sql = """
    WITH area AS (
        SELECT ST_Buffer(ST_MakePoint(0, 0), 1000) AS area
    ), mpnts AS (
        SELECT area, ST_GeneratePoints(area, 1000, 12) AS geom FROM area
    ), pnts AS (
        SELECT area, g.geom FROM mpnts
        LEFT JOIN LATERAL ST_DumpPoints(geom) AS g ON TRUE
    ), obf AS (
        SELECT area, {}({}) AS geom from pnts
    ) SELECT geom FROM obf WHERE geom IS NULL OR NOT ST_Within(geom, area);
"""

function_data = {
    "dp.pp_dispersion": [(100, 50)],
    "dp.pp_dispersion_constr": [(100, 50)],
    "dp.pp_donut": [(50, 100)],
    "dp.pp_donut_constr": [(50, 100)],
    "dp.pp_gaussian": [(100,)],
    "dp.pp_gaussian_constr": [(100,)],
    "dp.pp_ndispersion": [(100, 50)],
    "dp.pp_ndispersion_constr": [(100, 50)],
    "dp.pp_ndonut": [(50, 100)],
    "dp.pp_ndonut_constr": [(50, 100)],
    "dp.pp_nmix": [(1, 100), (100,)],
    "dp.pp_nmix_constr": [(100,)], # 4-parameter case is handled explicitly.
    "dp.pp_nrand": [(100,)],
    "dp.pp_nrand_constr": [(100,)],
    "dp.pp_ntheta_rand": [(0, math.pi, 100), (100,)],
    "dp.pp_ntheta_rand_constr": [(0, math.pi, 100), (100,)],
    "dp.pp_pinwheel": [(45, 100)],
    "dp.pp_pinwheel_constr": [(45, 100)],
    "dp.pp_radial_gaussian": [(100, 100)],
    "dp.pp_radial_gaussian_constr": [(100, 100)],
    "dp.pp_rand_dir": [(100,)],
    "dp.pp_rand_dir_constr": [(100,)],
    "dp.pp_rand": [(100,)],
    "dp.pp_rand_constr": [(100,)],
    "dp.pp_square": [(100,)],
    "dp.pp_square_constr": [(100,)],
    "dp.pp_theta_rand": [(0, math.pi, 100), (100,)],
    "dp.pp_theta_rand_constr": [(0, math.pi, 100), (100,)],
    "dp.pp_triangle": [(50, 100)],
    "dp.pp_triangle_constr": [(50, 100)],
}

class FunctionTester(unittest.TestCase):
    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        self.engine = sqlalchemy.create_engine(
            "postgresql+psycopg:///gisdb",
            connect_args={"options": '-c statement_timeout=50000'}
        )

        
    def run_function(self, function, *args):
        with self.engine.connect() as con:
            con.execute(text("SELECT setseed(0.5)"))
            df = pd.read_sql(
                function_test_sql.format(
                    function,
                    ", ".join(map(str, args))
                ),
                con
            )
            return df

    def do_test_function(self, constrained, function, *args):
        df = self.run_function(function, *args)
        #from IPython import embed; embed()
        self.assertTrue(df.loc[df["geom"].isna()].empty)
        self.assertEqual(df.empty,  constrained)

    def test_pp_nmix_constr_4(self):
        df = self.run_function(
            "dp.pp_nmix_constr",
            1,
            100,
            "geom",
            "area",
            4,
            50
        )
        # Make sure that at least some geometries were obfuscated and within
        # area.
        self.assertLess(sum(1 for x in df["geom"].isna() if x), 1000)
        self.assertTrue(df["geom"].loc[~df["geom"].isna()].empty)

    def test_jitterbound_version(self):
        df = pd.read_sql(
            """
            SELECT dp.jitterbound_version()
            """,
            self.engine
        )


for function, datas in function_data.items():
    for data in datas:
        constrained = function.endswith("_constr")
        name = function.removeprefix("dp.")
        data += ("geom",)
        if constrained:
            data += ("area",)
        setattr(
            FunctionTester,
            f"test_{name}_{len(data)}",
            (lambda c, f, d: lambda self: self.do_test_function(c, f, *d))(
                constrained,
                function,
                data
            )
        )
