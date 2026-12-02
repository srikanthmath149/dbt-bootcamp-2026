{{
    config(
        materialized='table',
        post_hook=["INSERT INTO DB.RAW_SCHEMA.MODEL_LOG(MODEL_NAME,STATUS,RUN_AT) values ('m1','COMPLETED',current_timestamp())"]
    )
}}

select * from {{ source('raw', 'orders') }}