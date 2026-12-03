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
      puts "parts1: #{solve_part1}" # 387
      puts "parts2: #{solve_part2}" # 1916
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
      potential_squares = []

      tree_positions = []
      tree_map.each_with_index do |row, row_number|
        row_tree_positions = row.each_index.select { row[_1] == "#" } # find all trees
        tree_positions << row_tree_positions
        potential_squares += compute_all_potential_squares(row_tree_positions.dup, row_number)
      end

      tree_positions.each_with_index do |cols, row|
        cols.each do |column|
          potential_squares += compute_all_potential_squares_but_rotated_for_position(row, column, tree_positions)
        end
      end

      potential_squares.count { valid_square?(_1) }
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

    def compute_all_potential_squares_but_rotated_for_position(row, column, tree_positions)
      return [] if row.zero?

      # if row,col is the fist corner, we look for any tree to the top right ('cause the non rotated squares are done already')
      potential_second_corners = []
      tree_positions[0..(row - 1)].each_with_index do |r, i|
        cols = r.select do |col|
          col > column
        end
        cols.map { |c| potential_second_corners << [i, c] } # we end up with a bunch of coordinates or second corners
      end

      # once we have a second corner, we can compute the resulting square
      potential_second_corners.map do |r2, c2|
        row_diff = r2 - row
        col_diff = c2 - column
        r3 = r2 + col_diff
        c3 = c2 - row_diff
        r4 = r3 - row_diff
        c4 = c3 - col_diff
        square = [[row, column], [r2, c2], [r3, c3], [r4, c4]] # get rotated
        square = nil if square.flatten.any?(&:negative?) # if the square is out of bond, we don't need it
        square
      end.compact
    end

    def valid_square?(positions)
      positions.all? { |row, col| @tree_map.dig(row, col) == "#" }
    end
  end
end
