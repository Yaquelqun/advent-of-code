# frozen_string_literal: true

module Solvers
  # Template solver, to be copy pasted each day
  class SquareFinder
    attr_reader :tree_map

    def initialize(endpoint: "day_3", input: nil)
      parsed_input = input || Helpers::InputParser.new(endpoint:)
                                                  .parse_data
      @tree_map = parsed_input.map { _1.split("") }
    end

    def solve
      puts "parts1: #{solve_part1}"
      puts "parts2: #{solve_part2}"
    end

    def solve_part1
      potential_squares = []

      tree_map.each_with_index do |row, row_number|
        tree_positions = row.each_index.select { row[_1] == "#" } # find all trees
        potential_squares += compute_all_potential_squares(tree_positions, row_number)
      end

      potential_squares.count { valid_square?(_1) }
    end

    def solve_part2
      "done2"
    end

    private

    def compute_all_potential_squares(tree_positions, row_number)
      result = []
      return result if tree_positions.size <= 1 # if we have only one position, ain't no square possible

      origin = tree_positions.shift
      tree_positions.each do |next_corner|
        second_row = row_number + (next_corner - origin)
        result << [[row_number, origin], [row_number, next_corner], [second_row, origin], [second_row, next_corner]]
      end
      result += compute_all_potential_squares(tree_positions, row_number)
    end

    def valid_square?(positions)
      positions.all? { |row, col| @tree_map.dig(row, col) == "#" }
    end
  end
end
