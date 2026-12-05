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
      puts "parts1: #{solve_part1}" # 7979 too high
      puts "parts2: #{solve_part2}"
    end

    def solve_part1
      max_size = barcodes.size
      current = 1
      barcodes.reduce(0) do |result, barcode|
        puts "#{current}/#{max_size}"
        puts "testing barcode #{barcode}"
        current += 1
        result + smallest_pattern_size(barcode)
      end
    end

    def solve_part2
      "done2"
    end

    private

    def smallest_pattern_size(barcode)
      char_list = build_char_list(barcode)
      return 1 if char_list.size <= 1 # If we have only ? or only one char, then the pattern is that single char

      # The shortest possible size for a pattern is the size of char_list
      # since a pattern has to include every letter at least once
      patterns = find_first_pattern(barcode, char_list)
      current_size = patterns.first.size
      until current_size > barcode.size # pattern can't be higher than the barcode
        # puts "checking #{patterns.size} patterns for barcode #{barcode}, patterns of size #{patterns.first.size}"
        return patterns.first.size if pattern_checks(patterns, barcode).any?

        # puts "no luck"
        patterns = expand_patterns(patterns, char_list)
        current_size += 1
      end
      raise "#{barcode} seems unsolvable for some reason"
    end

    def pattern_checks(patterns, barcode)
      # puts "testing this list: #{patterns.inspect}"
      patterns.map do |pattern|
        Ractor.new(pattern, barcode) do |pattern, barcode|
          barcode_size = barcode.size
          pattern_size = pattern.size
          pattern_count = (barcode_size / pattern_size.to_f).ceil

          potential_match = (pattern * pattern_count)[0..(barcode_size - 1)]
          # puts "testing #{potential_match.inspect} against #{barcode.inspect}"
          winning_pattern, winning_index = potential_match.each_with_index.detect do |char, i|
            barcode[i] != "?" && char != barcode[i]
          end

          if winning_pattern.nil?
            # puts "winning_pattern for #{barcode.inspect}: #{potential_match.inspect} at #{winning_index}"
            true
          else
            false
          end
        end
      end.map(&:value)
    end

    def expand_patterns(patterns, char_list)
      result = []
      patterns.each do |pattern|
        char_list.each do |new_char|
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

      [barcode[0..(first_unknown - 1)]] # the pattern has to start with the first non ? letters
    end

    def build_char_list(barcode)
      barcode.uniq.reject { _1 == "?" }
    end
  end
end
