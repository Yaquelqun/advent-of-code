# frozen_string_literal: true

module Helpers
  # Helper class for the FarmerPathMeasurer
  # that takes care of measuring a given program
  # for given steps
  class StepsMeasurer
    attr_reader :pattern, :pattern_size

    def initialize(pattern:)
      @pattern = pattern
      @pattern_size = pattern.length
    end

    def distance(program:)
      current_position = 0
      program.reduce(0) do |result, step|
        new_position = pattern.index(step)
        distance = step_distance(from: current_position, to: new_position)
        current_position = new_position
        result + distance
      end
    end

    private

    def step_distance(from:, to:)
      if to > from # moving down the instruction list
        to - from
      else # either going through to a previous instruction or doing a full loop
        pattern_size - (from - to)
      end
    end
  end
end
