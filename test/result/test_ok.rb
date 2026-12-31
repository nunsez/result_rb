# frozen_string_literal: true

require "test_helper"

class TestOk < Minitest::Test
  include Result::Mixin

  def test_pattern_matches_wrapped_array_as_single_value
    result = Ok([1, 2])
    assert_pattern { result => Ok([1, 2]) }
  end

  def test_deconstruct_keys_is_empty
    assert_equal({}, Ok(1).deconstruct_keys(nil))
  end

  # -- and --
  def test_and_maps_value_to_result
    result = Ok(2).and { |v| Ok(v * 2) }
    assert_pattern { result => Ok(4) }
  end

  def test_and_can_return_err
    result = Ok(2).and { |_v| Err("boom") }
    assert_pattern { result => Err("boom") }
  end

  # -- err --
  def test_err_returns_nil
    result = Ok(1)
    assert_nil result.err
  end

  # -- expect --
  def test_expect_returns_value
    result = Ok(1).expect("fail")
    assert_equal 1, result
  end

  # -- expect_err --
  def test_expect_err_raises
    error = assert_raises(StandardError) { Ok("value").expect_err("no err") }
    assert_equal "no err: value", error.message
  end

  # -- inspect_ok --
  def test_inspect_ok_yields_and_returns_self
    yielded = 0
    result = Ok(7).inspect_ok { |v| yielded = v }
    assert_equal 7, yielded
    assert_pattern { result => Ok }
  end

  # -- inspect_err --
  def test_inspect_err_does_not_yield_and_returns_self
    yielded = false
    result = Ok(1).inspect_err { yielded = true }
    refute yielded
    assert_pattern { result => Ok }
  end

  # -- err? --
  def test_err_is_false
    result = Ok(1)
    refute result.err?
  end

  # -- err_and? --
  def test_err_and_is_false
    yielded = false
    result = Ok(1).err_and? { yielded = true }
    refute result
    refute yielded
  end

  # -- ok? --
  def test_ok_is_true
    result = Ok(1)
    assert result.ok?
  end

  # -- ok_and? --
  def test_ok_and_with_truthy_block
    result = Ok(5).ok_and? { _1.positive? }
    assert result
  end

  def test_ok_and_with_falsy_block
    result = Ok(5).ok_and? { _1.negative? }
    refute result
  end

  def test_ok_and_returns_strict_boolean
    assert_equal(true, Ok(5).ok_and? { "truthy" })
    assert_equal(false, Ok(5).ok_and? { nil })
  end

  # -- map --
  def test_map_transforms_value_keeping_ok
    result = Ok(2).map { |v| v * 10 }
    assert_pattern { result => Ok(20) }
  end

  # -- map_err --
  def test_map_err_leaves_value_unchanged
    yielded = false
    result = Ok(3).map_err { yielded = true }
    refute yielded
    assert_pattern { result => Ok(3) }
  end

  # -- map_or --
  def test_map_or_applies_block_ignoring_default
    result = Ok(2).map_or(0) { _1 * 5 }
    assert_equal 10, result
  end

  # -- ok --
  def test_ok_returns_value
    result = Ok("value")
    assert_equal "value", result.ok
  end

  # -- or --
  def test_or_returns_self
    result = Ok(3).or { Err("boom") }
    assert_pattern { result => Ok(3) }
  end

  # -- unwrap --
  def test_unwrap_returns_value
    result = Ok("value")
    assert_equal "value", result.unwrap
  end

  # -- unwrap_err --
  def test_unwrap_err_raises
    error = assert_raises(StandardError) { Ok("value").unwrap_err }
    assert_includes error.message, "on an `Ok` value"
  end

  # -- unwrap_or --
  def test_unwrap_or_returns_value
    result = Ok("value").unwrap_or { "default" }
    assert_equal "value", result
  end
end
