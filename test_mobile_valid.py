from task_3 import is_valid_mobile
import pytest

def test_valid():

    assert is_valid_mobile("+91-9876543210")
    assert is_valid_mobile("+91 9876543210")
    assert is_valid_mobile("9876543210")

def test_invalid():

    assert not is_valid_mobile("56788728")
    assert not is_valid_mobile("0000000000000")
    assert not is_valid_mobile("123 567489")