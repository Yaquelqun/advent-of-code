require 'z3'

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

    def add_z3_assertions(solver)
      instructions.each { |instruction, options| send("#{instruction}_assertions", solver, **options) }
    end

    private

    def located_at(x:, y:)
      [x, y]
    end

    def located_at_assertions(solver, x:, y:)
      x_variable = Z3.Real("#{name}_x")
      y_variable = Z3.Real("#{name}_y")

      solver.assert(x_variable == x)
      solver.assert(y_variable == y)
    end

    def move_from(origin:, x_distance:, x_operation:, y_distance:, y_operation:)
      origin_object = objects_repo.detect { _1.name == origin }

      [origin_object.location.first.send(x_operation, x_distance),
       origin_object.location.last.send(y_operation, y_distance)]
    end

    def move_from_assertions(solver, origin:, x_distance:, x_operation:, y_distance:, y_operation:)
      target_x_variable = Z3.Real("#{name}_x")
      target_y_variable = Z3.Real("#{name}_y")
      origin_x_variable = Z3.Real("#{origin}_x")
      origin_y_variable = Z3.Real("#{origin}_y")

      x_operation == '+' ? solver.assert(target_x_variable - origin_x_variable == x_distance) : solver.assert(target_x_variable - origin_x_variable == -1 * x_distance)
      y_operation == '+' ? solver.assert(target_y_variable - origin_y_variable == y_distance) : solver.assert(target_y_variable - origin_y_variable == -1 * y_distance)
    end

    def between(first_point:, second_point:)
      first_point_object = objects_repo.detect { _1.name == first_point }
      second_point_object = objects_repo.detect { _1.name == second_point }
      [
        (first_point_object.location.first + second_point_object.location.first) / 2,
        (first_point_object.location.last + second_point_object.location.last) / 2
      ]
    end

    # While testing, i found out that this needs a float because sometimes the 
    # result is not an integer because of the /2
    def between_assertions(solver, first_point:, second_point:)
      target_x_variable = Z3.Real("#{name}_x")
      target_y_variable = Z3.Real("#{name}_y")
      first_point_x_variable = Z3.Real("#{first_point}_x")
      first_point_y_variable = Z3.Real("#{first_point}_y")
      second_point_x_variable = Z3.Real("#{second_point}_x")
      second_point_y_variable = Z3.Real("#{second_point}_y")

      solver.assert(2 * target_x_variable - first_point_x_variable - second_point_x_variable == 0)
      solver.assert(2 * target_y_variable - first_point_y_variable - second_point_y_variable == 0)
    end
  end
end
