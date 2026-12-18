-- Job demo-daily-totals, task totals: made by Priya Shah in Data & AI Studios.
-- :target_schema is the job parameter target_schema (catalog.schema), set per bundle target.
CREATE OR REPLACE TABLE IDENTIFIER(:target_schema || '.demo_totals')
AS
SELECT bucket, count(*) AS n FROM IDENTIFIER(:target_schema || '.demo_numbers') GROUP BY bucket;
