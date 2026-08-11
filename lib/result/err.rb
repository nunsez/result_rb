# frozen_string_literal: true

class Result
  # The unsuccessful variant of Result, wrapping an error `e`.
  class Err
    # @dynamic e
    private attr_reader :e

    def initialize(e)
      @e = e
    end

    def deconstruct
      if e.respond_to?(:deconstruct) # steep:ignore NoMethod
        e.deconstruct # steep:ignore NoMethod
      else
        [e]
      end
    end

    def deconstruct_keys(keys)
      if e.respond_to?(:deconstruct_keys) # steep:ignore NoMethod
        e.deconstruct_keys(keys) # steep:ignore NoMethod
      else
        {}
      end
    end

    def inspect = "#<Result::Err(#{e.inspect})>" # steep:ignore NoMethod

    def and = self

    def err = e

    def expect(msg)
      raise StandardError, "#{msg}: #{e}"
    end

    def expect_err(_msg) = e

    def inspect_ok = self

    def inspect_err = tap { yield(e) }

    def err? = true

    def err_and? = yield(e)

    def ok? = false

    def ok_and? = false

    def map = self

    def map_err = Err.new(yield(e))

    def map_or(default) = default

    def ok = nil

    def or = yield(e)

    def unwrap
      raise StandardError, "called `Result::unwrap()` on an `Err` value: #{e}"
    end

    def unwrap_err = e

    def unwrap_or = yield(e)
  end
end
