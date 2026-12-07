# frozen_string_literal: true

module Solvers
  # Template solver, to be copy pasted each day
  class ShovelFinder
    attr_reader :objects

    def initialize(endpoint: "day_7", input: nil)
      parsed_input = input || Helpers::InputParser.new(endpoint:)
                                                  .parse_data
      @objects = parsed_input.map { Helpers::LostObject.new(_1) }
      @objects.each { _1.objects_repo = @objects }
    end

    def solve
      puts "parts1: #{solve_part1}"
      puts "parts2: #{solve_part2}"
    end

    # Hopefully everything can be wrapped in the location object
    def solve_part1
      objects.detect { _1.name == "SHOVEL" }.location.join ","
    end

    def solve_part2
      "done_2"
    end
  end
end
