# frozen_string_literal: true

module Solvers
  # Template solver, to be copy pasted each day
  class PrinterOptimizer
    attr_reader :barcodes

    def initialize(endpoint: "template_endpoint", input: nil)
      parsed_input = input || Helpers::InputParser.new(endpoint:)
                                                  .parse_data
      @barcodes = parsed_input.map { _1.split("") }
    end

    def solve
      puts "parts1: #{solve_part1}"
      puts "parts2: #{solve_part2}"
    end

    def solve_part1
      barcodes.reduce(0) do |result, barcode|
        char_list = build_char_list(barcode)
        next 1 if char_list.size <= 1 # If we have only ? or only one char, then the pattern is that single char

        test_all_pa(bar_code)
      end
    end

    def solve_part2
      "done2"
    end

    private

    def build_char_list(barcode)
      barcode.uniq.reject { _1 == "?" }
    end
  end
end
