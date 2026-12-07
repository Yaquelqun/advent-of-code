# frozen_string_literal: true

module Solvers
  # Template solver, to be copy pasted each day
  class ShovelFinder
    attr_reader :objects

    def initialize(endpoint: "day_7", input: nil)
      parsed_input = input || Helpers::InputParser.new(endpoint:)
                                                  .parse_data
      @objects = parsed_input.map { build_from_instruction(_1) }
      @objects.each { _1.objects_repo = @objects }
      # Part 2 special, because of betrayal, some objects are only mentionned as targets
      # so let's initialize them too
      # orphan_objects
    end

    def solve
      puts "parts1: #{solve_part1}" # 15512,14274
      puts "parts2: #{solve_part2}"
    end

    # Hopefully everything can be wrapped in the location object
    def solve_part1
      objects.detect { _1.name == "SHOVEL" }.location.join ","
    end

    def solve_part2
      "done_2"
    end

    private

    def build_from_instruction(location_instruction)
      name, full_instruction = location_instruction.split("is").map(&:strip)
      instruction, options = generate_instruction(full_instruction)
      Helpers::LostObject.new(name:, instruction:, options:)
    end

    def generate_instruction(full_instruction)
      case full_instruction
      when /at (?<x>\d*),(?<y>\d*)/
        [:located_at, { x: Regexp.last_match(:x).to_i, y: Regexp.last_match(:y).to_i }]
      when /(?<x_operation>[+-])(?<x>\d*),(?<y_operation>[+-])(?<y>\d*) from (?<object_identifier>\S*)/
        [:move_from, { origin: Regexp.last_match(:object_identifier),
                       x_distance: Regexp.last_match(:x).to_i, x_operation: Regexp.last_match(:x_operation),
                       y_distance: Regexp.last_match(:y).to_i, y_operation: Regexp.last_match(:y_operation) }]
      when /between (?<first_point>\S*) and (?<second_point>\S*)/
        [:between, { first_point: Regexp.last_match(:first_point), second_point: Regexp.last_match(:second_point) }]
      end
    end
  end
end
