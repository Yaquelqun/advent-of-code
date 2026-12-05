# frozen_string_literal: true

require "spec_helper"

RSpec.describe Solvers::PrinterOptimizer do
  describe "#solve_part1" do
    {
      ["rgbrgbrgbr"] => 3,
      ["?rv"] => 2,
      ["v?g"] => 3,
      ["o??v???y"] => 5,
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
    let(:input) { "template_input" }

    it "returns the right result" do
      expect(subject).to eql "done2"
    end
  end
end
