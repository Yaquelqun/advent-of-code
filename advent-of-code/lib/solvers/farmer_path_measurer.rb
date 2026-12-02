# frozen_string_literal: true

module Solvers
  # Takes in a program and measures the distance
  # the farmer has to make to execute it
  # a program is a list of instruction
  # and to execute the next instruction, the farmer has
  # to go through the PATH from its current position
  # to the next one
  class FarmerPathMeasurer
    PATH = %w[r o y g b v].freeze
    attr_reader :steps, :measurer

    def initialize(endpoint: "day_2", input: nil)
      @steps = input || Helpers::InputParser.new(endpoint:).parse_data.first
      @steps = @steps.split("")
      @measurer = Helpers::StepsMeasurer.new(pattern: PATH)
    end

    def solve
      puts "parts1: #{solve_part1}"
      puts "parts2: #{solve_part2}"
    end

    # Given a program, measure the distance
    def solve_part1
      measurer.distance(program: steps)
    end

    # given a program, rearrange it to achieve
    # maximum distance
    def solve_part2
      tally = steps.tally
      new_program = ["r"] * tally["r"]
      remaining_path = (PATH - ["r"]).reverse # we want to wrap up as much as possible
      remaining_path.each do |step|
        next unless tally[step] # in spec, programs don't contain all steps

        new_program += ([step] * tally[step])
      end

      # There's probably an easier way to compute the distance
      # for the optimal program, but hey i already did that work
      # and it's reasonably fast so why bother
      measurer.distance(program: new_program)
    end
  end
end
