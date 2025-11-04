-- INPUT MODEL: user_session_channel (built as CTE)
with base as (
  select
    SESSIONID as session_id,
    USERID as user_id,
    CHANNEL as channel_id
  from {{ source('raw','USER_SESSION_CHANNEL') }}
)
select * from base
