# frozen_string_literal: true

module Solvers
  # Template solver, to be copy pasted each day
  class FarmerPathMeasurer
    PATH = %w[r o y g b v].freeze
    PATH_SIZE = 6

    attr_reader :steps

    def initialize(endpoint: "day_2", input: nil)
      @steps = input || Helpers::InputParser.new(endpoint:).parse_data.first
      @steps = @steps.split("")
    end

    def solve
      puts "parts1: #{solve_part1}"
      puts "parts2: #{solve_part2}"
    end

    def solve_part1
      current_position = 0
      steps.reduce(0) do |result, step|
        new_position = PATH.index(step)
        distance = step_distance(from: current_position, to: new_position)
        current_position = new_position
        result + distance
      end
    end

    def solve_part2
      "done2"
    end

    private

    def step_distance(from:, to:)
      if to > from # moving down the instruction list
        to - from
      else # either going through to a previous instruction or doing a full loop
        PATH_SIZE - (from - to)
      end
    end
  end
end
