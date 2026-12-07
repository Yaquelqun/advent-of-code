module Helpers
  # Helper for day 7
  # Takes in a instruction and parses it to provide amongst other things a location
  class LostObject
    attr_reader :name
    attr_accessor :objects_repo, :instructions

    def initialize(name:, instruction:, options:)
      @name = name
      @instructions = [[instruction, options]]
    end

    def location
      @location ||= instructions.map { |instruction, options| send(instruction, **options) }
                                .compact
                                .first
    end

    def related_object_names
      @related_object_names ||= {
        located_at: [],
        move_from: [options[:origin]],
        between: [options.values_at[first_point, second_point]]
      }[instruction]
    end

    def add_instruction(instruction, options)
      instructions << [instruction, options]
      self
    end

    private

    def located_at(x:, y:)
      [x, y]
    end

    def move_from(origin:, x_distance:, x_operation:, y_distance:, y_operation:)
      origin_object = objects_repo.detect { _1.name == origin }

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
