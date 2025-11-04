-- OUTPUT MODEL: session_summary (table)
with
user_session_channel as (select * from {{ ref('user_session_channel') }}),
session_timestamp     as (select * from {{ ref('session_timestamp') }}),

per_session as (
  select
    u.session_id,
    any_value(u.user_id)     as user_id,
    any_value(u.channel_id)  as channel_id,
    min(s.session_timestamp) as first_event_ts,
    max(s.session_timestamp) as last_event_ts,
    count(s.session_timestamp) as event_count
  from user_session_channel u
  left join session_timestamp s
    on u.session_id = s.session_id
  group by u.session_id
),

final as (
  select
    session_id as sessionId,
    user_id,
    channel_id,
    first_event_ts,
    last_event_ts,
    datediff('second', first_event_ts, last_event_ts) as session_duration_seconds,
    event_count
  from per_session
)
select * from final
