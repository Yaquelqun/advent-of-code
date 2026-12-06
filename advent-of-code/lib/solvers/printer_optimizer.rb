# frozen_string_literal: true

module Solvers
  # Template solver, to be copy pasted each day
  class PrinterOptimizer
    attr_reader :barcodes

    def initialize(endpoint: "day_4", input: nil)
      parsed_input = input || Helpers::InputParser.new(endpoint:)
                                                  .parse_data
      @barcodes = parsed_input.map { _1.split("") }
    end

    def solve
      puts "parts1: #{solve_part1}" # 7968 too high
      puts "parts2: #{solve_part2}"
    end

    def solve_part1
      max_size = barcodes.size
      current = 1
      barcodes.reduce(0) do |result, barcode|
        puts "#############"
        puts "#{current}/#{max_size}"
        puts "testing barcode #{barcode}"
        current += 1
        to_add = smallest_pattern_size(barcode)
        puts "smallest_barcode is of size #{to_add}"
        result + to_add
      end
    end

    def solve_part2
      # part 1 is obv not going to fit so it was fun but im gotta have to find smthg else
      # that does not rely on checking a bunch of patterns
      # For a pattern of size s to work, the char 0, 0 + s, 0 + 2s ... need to all be the same (or contain a ?)
      # Which is not what this does but hey, it works
      mega_barcode = barcodes.flatten
      (1..mega_barcode.size - 1).each do |pattern_size|
        minimal = true
        mega_barcode.each_with_index do |element, index|
          next if element == "?"

          minimal = false unless [element, "?", nil].include?(mega_barcode[index + pattern_size])
        end
        return pattern_size if minimal
      end
    end

    private

    def smallest_pattern_size(barcode)
      char_list = build_char_list(barcode)
      if char_list.size <= 1 # If we have only ? or only one char, then the pattern is that single char
        puts "pattern is trivial and answer is 1"
        return 1
      end

      # The shortest possible size for a pattern is the size of char_list
      # since a pattern has to include every letter at least once
      patterns = find_first_pattern(barcode, char_list)
      current_size = patterns.first.size
      until current_size > barcode.size # pattern can't be higher than the barcode
        puts "checking #{patterns.size} patterns of size #{patterns.first.size}"
        found_pattern, remaining_patterns = pattern_checks(patterns, barcode)
        return patterns.first.size if found_pattern

        # puts "no luck"
        patterns = expand_patterns(remaining_patterns, char_list, barcode)
        current_size += 1
      end
      raise "#{barcode} seems unsolvable for some reason"
    end

    def pattern_checks(patterns, barcode)
      remaining_patterns = patterns.dup
      patterns.each do |pattern|
        # Optimization step: If the pattern doesn't event match the
        # first n chars, we can discard it from the pattern list entirely
        next remaining_patterns.delete(pattern) unless valid_pattern?(pattern, barcode[0..(pattern.size - 1)])

        if valid_pattern?(pattern, barcode)
          puts "winning_pattern for #{barcode.inspect}: #{pattern.inspect}"
          return [true, remaining_patterns]
        end
      end
      [false, remaining_patterns]
    end

    def valid_pattern?(pattern, barcode)
      barcode_size = barcode.size
      pattern_size = pattern.size
      pattern_count = (barcode_size / pattern_size.to_f).ceil

      potential_match = (pattern * pattern_count)[0..(barcode_size - 1)]

      discrepancy, _winning_index = potential_match.each_with_index.detect do |char, i|
        barcode[i] != "?" && char != barcode[i]
      end

      # discrepancy is nil if the pattern matches the barcode
      !discrepancy
    end

    def expand_patterns(patterns, char_list, barcode)
      result = []
      current_round_char = barcode[patterns.first.size]
      puts "current_round_char is #{current_round_char.inspect}"
      chars_to_add = current_round_char && current_round_char == "?" ? char_list : [current_round_char]
      puts "chars to add are #{chars_to_add.inspect}"
      patterns.each do |pattern|
        chars_to_add.each do |new_char|
          result << (pattern + [new_char])
        end
      end
      result
    end

    # Could be optimized if there are no ?
    def find_first_pattern(barcode, char_list)
      first_unknown = barcode.index("?")
      # If the first char is a ?, who knows what the start of the pattern is
      return char_list.dup.map { [_1] } if first_unknown.to_i.zero?

      stop_index = [first_unknown - 1, char_list.size - 1].min
      [barcode[0..stop_index]] # the pattern has to start with the first few non ? letters
    end

    def build_char_list(barcode)
      barcode.uniq.reject { _1 == "?" }
    end
  end
end
