# Bundle data_ai_studios

Made in Data & AI Studios from studio jobs and the pipelines they run. Each job writes to the schema in its
`target_schema` parameter, which each target sets:

| Target | Mode | Writes to |
|---|---|---|
| dev | development: names prefixed with you, schedules paused | dlthack.ml_studio |
| prod | production: what CI deploys from the base branch | dlthack.ml_studio_prod |

Try it with the Databricks CLI:

```
databricks bundle validate -t dev
databricks bundle deploy -t dev
databricks bundle run -t dev <job>
```

CI (see the workflow next to this bundle) validates pull requests against prod and deploys the base branch to
prod, signed in as a service principal: DATABRICKS_HOST, DATABRICKS_CLIENT_ID and DATABRICKS_CLIENT_SECRET.
The prod schema must exist, and that principal needs to create tables in it and read the tables the jobs read.

Files under src/ are copies taken when they were added. To change a job, change it in Data & AI Studios and add
it to the bundle again, or edit these files and keep them as the source from then on.
