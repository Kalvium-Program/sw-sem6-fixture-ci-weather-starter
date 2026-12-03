select
    station_id,
    nullif(rain_mm, 0) as rain_mm
from {{ ref('rain_fixture') }}
