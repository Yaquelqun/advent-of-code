# frozen_string_literal: true

module Solvers
  # Template solver, to be copy pasted each day
  class AirfieldGridBuilder
    attr_reader :airfield

    def initialize(endpoint: "day6", input: nil)
      parsed_input = input || Helpers::InputParser.new(endpoint:)
                                                  .parse_data
      raw_links = parsed_input.map { _1.split("-") }
                              .map { [_1.to_i, _2.split(",").map(&:to_i)] }
      @airfield = ::Helpers::AirfieldGrid.new(raw_links)
    end

    def solve
      puts "parts1: #{solve_part1}"
      puts "parts2: #{solve_part2}"
    end

    def solve_part1
      byebug
      "done1"
    end

    def solve_part2
      "done2"
    end
  end
end
