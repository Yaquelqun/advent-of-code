# frozen_string_literal: true

module Solvers
  # Template solver, to be copy pasted each day
  class AirfieldGridBuilder
    def initialize(endpoint: "day6", input: nil)
      parsed_input = input || Helpers::InputParser.new(endpoint:)
                                                  .parse_data
      @steps = parsed_input
    end

    def solve
      puts "parts1: #{solve_part1}"
      puts "parts2: #{solve_part2}"
    end

    def solve_part1
      "done1"
    end

    def solve_part2
      "done2"
    end
  end
end
