# frozen_string_literal: true

require "spec_helper"

RSpec.describe Solvers::AirfieldGridBuilder do
  describe "#solve_part1" do
    subject { described_class.new(input:).solve_part1 }
    let(:input) { ["7-8", "6-9,8", "1-4,6", "5-7,6,2", "9-2,4", "3-1", "8-3"] }

    it "returns the right result" do
      expect(subject).to eql 6
    end
  end

  describe "#solve_part2" do
    subject { described_class.new(input:).solve_part2 }
    let(:input) { ["7-8", "6-9,8", "1-4,6", "5-7,6,2", "9-2,4", "3-1", "8-3"] }

    xit "returns the right result" do
      expect(subject).to eql "done2"
    end
  end
end
