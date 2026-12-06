# frozen_string_literal: true

module Solvers
  # Template solver, to be copy pasted each day
  class MicrowaveButtonPusher
    attr_reader :buttons

    def initialize(endpoint: "day_5", input: nil)
      parsed_input = input || Helpers::InputParser.new(endpoint:)
                                                  .parse_data
                                                  .first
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

        round_number += 1
      end
      reachable_values.sum
    end

    def solve_part2
      # Wanna try doing smthg different
      buttons_to_push = buttons.map { Helpers::MicrowaveButton.new(button: _1) }
      # each reachable value now has a list of button to press next to it
      reachable_values = [0]
      i = 0
      until reachable_values[i].nil?
        value = reachable_values[i]
        buttons_to_push.each do |button|
          new_value = button.push(value)
          next if reachable_values.include?(new_value) || new_value.to_s.size > 4

          reachable_values << new_value
        end
        i += 1
      end
      reachable_values.sum
    end
  end
end
