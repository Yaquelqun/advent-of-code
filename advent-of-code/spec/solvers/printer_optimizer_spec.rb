# frozen_string_literal: true

require "spec_helper"

RSpec.describe Solvers::PrinterOptimizer do
  describe "#solve_part1" do
    {
      ["rgbrgbrgbr"] => 3,
      ["?rv"] => 2,
      ["v?g"] => 3,
      ["o??v???y"] => 5,
      ["?????bo?"] => 2,
      ["??bg?v??"] => 4,
      ["??b?????"] => 1,
      ["???"] => 1
    }.each do |sequence, result|
      it "returns the right result for #{sequence}" do
        expect(described_class.new(input: sequence).solve_part1).to eql result
      end
    end
  end

  describe "#solve_part2" do
    subject { described_class.new(input:).solve_part2 }
    {
      ["rro???g?g?????r???????g???yy?v?o???vb?g???y??v?or????r?o????????r??v?r"] => 16
    }.each do |sequence, result|
      it "returns the right result for #{sequence}" do
        expect(described_class.new(input: sequence).solve_part2).to eql result
      end
    end
  end
end
