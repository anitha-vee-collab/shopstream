  USE ROLE ACCOUNTADMIN;
  USE WAREHOUSE SHOPSTREAM_WH;
  USE DATABASE SHOPSTREAM;
  USE  SCHEMA RAW;

  CREATE OR REPLACE TABLE RAW.CUSTOMER (
    customer_id      VARCHAR,
    first_name       VARCHAR,
    last_name        VARCHAR,
    email            VARCHAR,
    city             VARCHAR,
    state            VARCHAR,
    segment          VARCHAR,
    updated_at       TIMESTAMP_NTZ,
    _file_name       VARCHAR,                                   -- which S3 file the row came from
    _file_row_number NUMBER,                                    -- row position inside that file
    _loaded_at       TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()  -- when Snowflake loaded it
);

COPY INTO customer
    (customer_id , 
    first_name ,
    last_name ,
    email,
    city,
    state ,
    segment,
    updated_at,       
    _file_name,                                   -- which S3 file the row came from
    _file_row_number)
FROM 
    (SELECT $1,$2,$3,$4,$5,$6,$7,$8,
            METADATA$FILENAME, METADATA$FILE_ROW_NUMBER
    FROM @stg_s3_raw/customer/);

   SELECT * FROM customer ORDER BY customer_id, updated_at ;

