# frozen_string_literal: true

module Solvers
  # Template solver, to be copy pasted each day
  class PasswordGenerator
    attr_reader :seed, :password_start, :password_end

    def initialize(endpoint: "day_8", input: nil)
      parsed_input = input || Helpers::InputParser.new(endpoint:)
                                                  .parse_data
                                                  .map { _1.split(": ") }
      @seed, @password_start, @password_length = parsed_input.map(&:last)
      @password_start -= 1
      @password_end = password_start + password_length
    end

    def solve
      puts "parts1: #{solve_part1}"
      puts "parts2: #{solve_part2}"
    end

    def solve_part1
    end

    def solve_part2
      "done2"
    end
  end
end
