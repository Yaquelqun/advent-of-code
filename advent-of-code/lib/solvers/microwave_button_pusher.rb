# frozen_string_literal: true

module Solvers
  # Template solver, to be copy pasted each day
  class MicrowaveButtonPusher
    attr_reader :buttons

    def initialize(endpoint: "template_endpoint", input: nil)
      parsed_input = input || Helpers::InputParser.new(endpoint:)
                                                  .parse_data
      @buttons = parsed_input.split
    end

    def solve
      puts "parts1: #{solve_part1}"
      puts "parts2: #{solve_part2}"
    end

    def solve_part1(max_round = 3)
      round_number = 0
      reachable_values = [0] # all possible values

      # all buttons that are relevant to be pressed
      buttons_to_press =
        buttons.map do
          Helpers::MicrowaveButton.new(button: _1)
        end

      until round_number == max_round # For 3 rounds
        round_values = []

        reachable_values.each do |value| # For each existing value
          buttons_to_press.each do |button| # Press each button
            round_values << button.push(value)
          end
        end

        reachable_values += round_values.uniq
        reachable_values.uniq!.sort!
        puts "end of round #{round_number}"
        puts "currently reached_values #{reachable_values.inspect}"

        round_number += 1
      end
      reachable_values.sum
    end

    def solve_part2
      "done2"
    end
  end
end
