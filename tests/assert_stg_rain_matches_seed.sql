-- dbt fails this test if the query returns any differences.
with expected as (
    select station_id, rain_mm from {{ ref('rain_fixture') }}
), actual as (
    select station_id, rain_mm from {{ ref('stg_rain') }}
), missing_or_changed as (
    select * from expected
    except all
    select * from actual
), extra_or_changed as (
    select * from actual
    except all
    select * from expected
)
select 'missing_or_changed' as difference, * from missing_or_changed
union all
select 'extra_or_changed' as difference, * from extra_or_changed
