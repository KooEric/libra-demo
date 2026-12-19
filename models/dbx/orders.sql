SELECT o.o_orderkey, o.o_custkey, o.o_orderstatus, o.o_totalprice
FROM samples.tpch.orders o
LEFT JOIN samples.tpch.lineitem l ON l.l_orderkey = o.o_orderkey
WHERE o.o_orderdate >= DATE '1998-07-01'
