# libra-demo

A demo of the [libra SQL diff Action](https://github.com/KooEric/de-arsenal) from DE Arsenal.

`models/orders.sql` reads `warehouse.duckdb` (TPC-H, scale 0.1). A pull request that changes
the SQL gets a comment with how the result moves: row count, duplicate keys, changed columns.
The Action runs inside your warehouse and posts only aggregates.
