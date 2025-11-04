{% snapshot snapshot_session_summary %}

{{
  config(
    target_database = 'USER_DB_PENGUIN',
    target_schema   = 'ANALYTICS',
    unique_key      = 'sessionId',
    strategy        = 'timestamp',
    updated_at      = 'last_event_ts'
  )
}}

select * from {{ ref('session_summary') }}

{% endsnapshot %}

