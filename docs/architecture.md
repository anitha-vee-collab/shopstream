# Architecture

[Daily source file: changed records only]
        |
        v
   S3 landing zone   s3://bucket/raw/<entity>/dt=YYYY-MM-DD/file.csv
        |
        v   (external stage + COPY INTO)
   Snowflake RAW      append-only, every row keeps its file name + load time
        |
        v   (dbt staging models)
   Snowflake STAGING  cleaned, typed, one row per source record
        |
        v   (dbt snapshots / incremental models)
   Snowflake MARTS    dimensions with full history (SCD Type 2) + fact tables

   Airflow (above everything): schedules and sequences all the steps
   Git (beside everything): version-controls the code