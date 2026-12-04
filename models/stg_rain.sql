select
    station_id,
    rain_mm
from {{ ref('rain_fixture') }}
