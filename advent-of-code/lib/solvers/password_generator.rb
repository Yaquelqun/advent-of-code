# frozen_string_literal: true

module Solvers
  # Template solver, to be copy pasted each day
  class PasswordGenerator
    attr_reader :seed, :password_start, :password_length, :password_end

    def initialize(endpoint: "day_8", input: nil)
      parsed_input = input || Helpers::InputParser.new(endpoint:)
                                                  .parse_data
                                                  .map { _1.split(": ") }
      @seed, @password_start, @password_length = parsed_input.map(&:last)
      @password_length = password_length.to_i
      @password_start = @password_start.to_i - 1
      @password_end = (@password_start + @password_length.to_i) - 1
    end

    def solve
      puts "parts1: #{solve_part1}"
      puts "parts2: #{solve_part2}"
    end

    def solve_part1
      generated_password = seed.split("")
      round = 1
      until generated_password.length >= password_end
        puts "#{password_end - generated_password.length} chars to go"
        generated_password += generated_password.first(round).reverse
        generated_password.shift
        @password_start -= 1
        @password_end -= 1
        round += 1
      end
      generated_password[password_start..password_end].join
    end

    def solve_part2
      @password_start += 100_000_000_000_000
      @password_end += 100_000_000_000_000
      solve_part1
    end
  end
end
