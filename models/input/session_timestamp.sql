-- INPUT MODEL: session_timestamp (built as CTE)
with base as (
  select
    SESSIONID as session_id,
    TS as session_timestamp
  from {{ source('raw','SESSION_TIMESTAMP') }}
)
select * from base
