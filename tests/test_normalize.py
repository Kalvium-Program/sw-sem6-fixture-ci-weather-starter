import pytest

from normalize import normalize_station


@pytest.mark.parametrize("source, expected", [(" st-01 ", "ST-01"), ("ST-02", "ST-02")])
def test_normalize_station(source, expected):
    assert normalize_station(source) == expected
