# frozen_string_literal: true

module Solvers
  # Template solver, to be copy pasted each day
  class PasswordGenerator
    attr_reader :seed, :password_start, :password_length, :password_end

    def initialize(endpoint: "day_8", input: nil)
      parsed_input = input || Helpers::InputParser.new(endpoint:)
                                                  .parse_data
                                                  .map { _1.split(": ") }
      seed, @password_start, @password_length = parsed_input.map(&:last)
      @password_length = password_length.to_i
      @password_start = @password_start.to_i - 1
      @password_end = (@password_start + @password_length.to_i) - 1
      @seed = seed.split("")
    end

    def solve
      puts "parts1: #{solve_part1}"
      puts "parts2: #{solve_part2}"
    end

    # Go forward method, generate each round until we've covered the
    # password like the example does
    def solve_part1
      generated_password = seed
      p_start = password_start
      p_end = password_end

      round = 1
      until generated_password.length >= p_end
        # puts "#{p_end - generated_password.length} chars to go"
        generated_password += generated_password.first(round).reverse
        generated_password.shift
        p_start -= 1
        p_end -= 1
        round += 1
      end
      generated_password[p_start..p_end].join
    end

    def solve_part2
      p_start = password_start + 100000000000000
      p_end = password_end + 100000000000000
      (p_start..p_end).map { password_char(_1) }.join
    end

    private

    # Probably a recursive method
    # The idea is to first try and find in which round r that position is generated and the index of the first and last element of that round
    # once we know the round, we know that the first element of that round is at position (r-1) + r
    # and the last element of that round is at position r-1 so finding a middle element origin is easy
    # (outside of position 0, 1, 2 .. seed_size - 1) which are obviously the seed directly
    # we then keep going until we go back to the seed
    # Step 4:
    # abcdeacbedc
    #    ^^^^    vvvv
    # abcdeacbedccaed
    # From this example, we know that the last d of step4 comes from the position 4 in the password,
    # the e before it comes from the position 5, the a from position 6 etc
    # that a that comes from position 6 was generated in the round 1 so we know that it's the first letter of the password and can return a
    def password_char(position)
      # puts "looking for position #{position}"
      if seed[position]
        # puts "found it, it's #{seed[position]}"
        # puts "###########"
        return seed[position] 
      end
      round_number, round_last_position = round_info(position)
      origin_position = round_number + (round_last_position - position) - 1 # that -1 fucker
      password_char(origin_position)
    end

    def round_info(position)
      round_number = 1
      round_last_position = seed.size
      # This will fail if the position is in the seed, but that use case is the return guard of the recurrence
      until round_last_position >= position 
        round_number += 1
        round_last_position += round_number
      end
      # puts "position #{position} is in round #{round_number} that ends at position #{round_last_position}"
      [round_number, round_last_position]
    end
  end
end
