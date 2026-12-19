SELECT o_orderkey, o_custkey, o_orderstatus, o_totalprice
FROM samples.tpch.orders
WHERE o_orderdate >= DATE '1998-07-01'
