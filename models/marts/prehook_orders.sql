{{
    config(
        materialized='table',
        pre_hook=["CREATE OR REPLACE TEMPORARY TABLE DB.DBT_SMATH.temp_orders as SELECT * FROM DB.RAW_SCHEMA.ORDERS"]
    )
}}

with cte as (
    select * from DB.DBT_SMATH.temp_orders
)
select * from cte