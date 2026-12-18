# tests/test_integration.py
from math_utils import mean


def test_importable():
    assert callable(mean)
