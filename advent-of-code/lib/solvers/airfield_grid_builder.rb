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

    # Here's the pitch, we start for a corner in a diagonal array
    # get the 2 neighbours
    # get the only other node neighbouring those 2 outside of
    # at that point we've done one step on the diagonal and add that node to the diagonal array
    # we continue until we hit another corner
    # at that point the center is the value in middle of the array
    def solve_part1
      diagonal_array = [airfield.corners.sample]
      remaining_corners = airfield.corners - diagonal_array

      until (diagonal_array & remaining_corners).any?
        puts diagonal_array.inspect
        current_point = diagonal_array.last

        # The - neighbour is to force the same "direction"
        neighbours = airfield.neighbours(current_point) - neighbours.to_a
        next_point = (airfield.common_neighbours(neighbours) - diagonal_array).first
        diagonal_array << next_point
      end

      diagonal_array[diagonal_array.size / 2]
    end

    def solve_part2
      "done2"
    end
  end
end
