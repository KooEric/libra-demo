SELECT o.o_orderkey, o.o_custkey, o.o_orderdate, o.o_totalprice, l.l_returnflag
FROM orders o
LEFT JOIN lineitem l ON l.l_orderkey = o.o_orderkey
WHERE o.o_orderdate >= DATE '1995-01-01'
