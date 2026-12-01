# frozen_string_literal: true

module Solvers
  # Day1 solver: List contains a bunch of container ids.
  # Part1: Find the most common containers and multiply their ids
  # Part2: Find the least common containers and multiply their ids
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
      sorted_containers.last(3)
                       .inject(&:*)
    end

    def solve_part2
      sorted_containers.first(3)
                       .inject(&:*)
    end

    private

    def sorted_containers
      @sorted_containers ||= container_ids.tally.to_a # gives an array of arrays with [container_id, number_of_appearances]
                                          .sort_by(&:last) # sort by appearance number
                                          .map(&:first) # keep only the container ids
    end
  end
end
