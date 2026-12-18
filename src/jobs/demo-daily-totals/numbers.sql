-- Job demo-daily-totals, task numbers: made by Priya Shah in Data & AI Studios.
-- :target_schema is the job parameter target_schema (catalog.schema), set per bundle target.
CREATE OR REPLACE TABLE IDENTIFIER(:target_schema || '.demo_numbers')
COMMENT 'Synthetic numbers'
AS
SELECT id, id % 3 AS bucket FROM range(30);
