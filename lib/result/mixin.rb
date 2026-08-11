# frozen_string_literal: true

class Result
  # A module that can be included for easier access to Result::Ok and Result::Err.
  module Mixin
    Ok = Result::Ok

    Err = Result::Err

    # Value constructors
    module Constructors
      def Ok(t) = Ok.new(t) # rubocop:disable Naming/MethodName

      def Err(e) = Err.new(e) # rubocop:disable Naming/MethodName
    end

    include Constructors
  end
end
