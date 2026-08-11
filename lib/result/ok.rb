# frozen_string_literal: true

class Result
  # The successful variant of Result, wrapping a value `t`.
  class Ok
    # @dynamic t
    private attr_reader :t

    def initialize(t)
      @t = t
    end

    def deconstruct
      if t.respond_to?(:deconstruct) # steep:ignore NoMethod
        t.deconstruct # steep:ignore NoMethod
      else
        [t]
      end
    end

    def deconstruct_keys(keys)
      if t.respond_to?(:deconstruct_keys) # steep:ignore NoMethod
        t.deconstruct_keys(keys) # steep:ignore NoMethod
      else
        {}
      end
    end

    def inspect = "#<Result::Ok(#{t.inspect})>" # steep:ignore NoMethod

    def and = yield(t)

    def err = nil

    def expect(_msg) = t

    def expect_err(msg)
      raise StandardError, "#{msg}: #{t}"
    end

    def inspect_ok = tap { yield(t) }

    def inspect_err = self

    def err? = false

    def err_and? = false

    def ok? = true

    def ok_and? = yield(t)

    def map = Ok.new(yield(t))

    def map_err = self

    def map_or(_default) = yield(t)

    def ok = t

    def or = self

    def unwrap = t

    def unwrap_err
      raise StandardError, "called `Result::unwrap_err()` on an `Ok` value: #{t}"
    end

    def unwrap_or = t
  end
end
