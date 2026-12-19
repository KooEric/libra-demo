# libra-demo

A demo of the [libra SQL diff Action](https://github.com/KooEric/de-arsenal) from DE Arsenal.

`models/orders.sql` reads `warehouse.duckdb` (TPC-H, scale 0.1). A pull request that changes
the SQL gets a comment with how the result moves: row count, duplicate keys, changed columns.
The Action runs inside your warehouse and posts only aggregates.

## The same check inside Databricks

`models/dbx/orders.sql` reads `samples.tpch.orders`, the sample catalog every Databricks
workspace has. `.github/workflows/libra-databricks.yml` runs the old and the new SQL on a
SQL warehouse and comments the same aggregates. It works on Databricks Free Edition (one
serverless 2X-Small warehouse).

Set three repository secrets (Settings → Secrets and variables → Actions):

| Secret | Value |
|---|---|
| `DATABRICKS_SERVER_HOSTNAME` | workspace host, without `https://` |
| `DATABRICKS_HTTP_PATH` | the warehouse's HTTP path (SQL Warehouses → Connection details) |
| `DATABRICKS_TOKEN` | a personal access token |

Without the secrets, and on pull requests from forks, the job says so and passes without
running libra. A model that is new in the pull request has no old version to compare with,
so the first comment appears on the pull request after the one that adds it.

