# frozen_string_literal: true

require "test_helper"

class TestErr < Minitest::Test
  include Result::Mixin

  def test_pattern_matches_wrapped_array_as_single_value
    result = Err([1, 2])
    assert_pattern { result => Err([1, 2]) }
  end

  def test_deconstruct_keys_is_empty
    assert_equal({}, Err(1).deconstruct_keys(nil))
  end

  # -- and --
  def test_and_returns_self_without_yield
    result = Err("boom").and { Ok(1) }
    assert_pattern { result => Err }
  end

  # -- err --
  def test_err_returns_error
    result = Err("boom")
    assert_equal "boom", result.err
  end

  # -- expect --
  def test_expect_raises
    error = assert_raises(StandardError) { Err("boom").expect("fail") }
    assert_equal "fail: boom", error.message
  end

  # -- expect_err --
  def test_expect_err_returns_error
    result = Err("boom")
    assert_equal "boom", result.expect_err("no err")
  end

  # -- inspect_ok --
  def test_inspect_ok_does_not_yield_and_returns_self
    yielded = false
    result = Err("boom").inspect_ok { yielded = true }
    refute yielded
    assert_pattern { result => Err }
  end

  # -- inspect_err --
  def test_inspect_err_yields_and_returns_self
    yielded = 0
    result = Err(5).inspect_err { |e| yielded = e }
    assert_equal 5, yielded
    assert_pattern { result => Err }
  end

  # -- err? --
  def test_err_is_true
    result = Err("boom")
    assert result.err?
  end

  # -- err_and? --
  def test_err_and_with_truthy_block
    result = Err(5).err_and? { _1.positive? }
    assert result
  end

  def test_err_and_with_falsy_block
    result = Err(5).err_and? { _1.negative? }
    refute result
  end

  # -- ok? --
  def test_ok_is_false
    result = Err("boom")
    refute result.ok?
  end

  # -- ok_and? --
  def test_ok_and_is_false
    yielded = false
    result = Err("boom").ok_and? { yielded = true }
    refute result
    refute yielded
  end

  def test_err_and_returns_strict_boolean
    assert_equal(true, Err(5).err_and? { "truthy" })
    assert_equal(false, Err(5).err_and? { nil })
  end

  # -- map --
  def test_map_returns_self_without_yield
    yielded = false
    result = Err(5).map { yielded = true }
    refute yielded
    assert_pattern { result => Err(5) }
  end

  # -- map_err --
  def test_map_err_transforms_error_keeping_err
    result = Err(2).map_err { |e| e * 100 }
    assert_pattern { result => Err(200) }
  end

  # -- map_or --
  def test_map_or_returns_default
    result = Err(5).map_or(0) { |v| v * 10 }
    assert_equal 0, result
  end

  # -- ok --
  def test_ok_returns_nil
    result = Err("boom")
    assert_nil result.ok
  end

  # -- or --
  def test_or_yields_error_and_returns_result
    result = Err(5).or { Ok(_1 * 2) }
    assert_pattern { result => Ok(10) }
  end

  # -- unwrap --
  def test_unwrap_raises
    error = assert_raises(StandardError) { Err("boom").unwrap }
    assert_includes error.message, "on an `Err` value"
  end

  # -- unwrap_err --
  def test_unwrap_err_returns_error
    result = Err("boom")
    assert_equal "boom", result.unwrap_err
  end

  # -- unwrap_or --
  def test_unwrap_or_yields_error_and_returns_value
    value = Err(5).unwrap_or { _1.to_s }
    assert_equal "5", value
  end
end
