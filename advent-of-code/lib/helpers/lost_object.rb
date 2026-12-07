module Helpers
  # Helper for day 7
  # Takes in a instruction and parses it to provide amongst other things a location
  class LostObject
    attr_reader :name, :instruction, :options
    attr_accessor :objects_repo

    def initialize(location_instruction)
      @name, full_instruction = location_instruction.split("is").map(&:strip)
      @instruction, @options = generate_instruction(full_instruction)
    end

    def location
      @location ||= send(instruction, **options)
    end

    private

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

    def located_at(x:, y:)
      [x, y]
    end

    def move_from(origin:, x_distance:, x_operation:, y_distance:, y_operation:)
      origin_object = objects_repo.detect { _1.name == origin }
      return [] if origin_object.nil?

      [origin_object.location.first.send(x_operation, x_distance),
       origin_object.location.last.send(y_operation, y_distance)]
    end

    def between(first_point:, second_point:)
      first_point_object = objects_repo.detect { _1.name == first_point }
      second_point_object = objects_repo.detect { _1.name == second_point }
      [
        (first_point_object.location.first + second_point_object.location.first) / 2,
        (first_point_object.location.last + second_point_object.location.last) / 2
      ]
    end
  end
end
