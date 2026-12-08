# frozen_string_literal: true

module Solvers
  # Template solver, to be copy pasted each day
  class PasswordGenerator
    attr_reader :seed, :password_start, :password_end

    def initialize(endpoint: "day_8", input: nil)
      parsed_input = input || Helpers::InputParser.new(endpoint:)
                                                  .parse_data
                                                  .map { _1.split(": ") }
      @seed, @password_start, @password_length = parsed_input.map(&:last)
      @password_start = @password_start.to_i - 1
      @password_end = (@password_start + @password_length.to_i) - 1
    end

    def solve
      puts "parts1: #{solve_part1}"
      puts "parts2: #{solve_part2}"
    end

    def solve_part1
      generated_password = seed.split("")
      round = 0
      until generated_password.length >= password_end
        puts "currently at #{generated_password.join}"
        generated_password += generated_password[round..(2 * round)].reverse
        round += 1
      end
      generated_password[password_start..password_end].join
    end

    def solve_part2
      "done2"
    end
  end
end
