# frozen_string_literal: true

# Day1 solver: List contains a bunch of container ids.
# Part1: Find the most common containers and multiply their ids
module Solvers
  class ContainerIdParser
    attr_reader :container_ids

    def initialize(endpoint: "day_1")
      @container_ids = Helpers::InputParser.new(endpoint:)
                                   .parse_data
                                   .map(&:to_i)
    end

    def solve
      puts "parts1: #{solve_part1}"
      puts "parts2: #{solve_part2}"
    end

    def solve_part1
      container_ids.tally.to_a
                   .sort_by(&:last).reverse
                   .first(3).map(&:first)
                   .inject(&:*)
    end

    def solve_part2
      'done2'
    end
  end
end