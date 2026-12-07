# frozen_string_literal: true

require "spec_helper"

RSpec.describe Solvers::ShovelFinder do
  describe "#solve_part1" do
    subject { described_class.new(endpoint:).solve_part1 }
    let(:endpoint) { "day_7_test" }

    it "returns the right result" do
      expect(subject).to eql "10185,13797"
    end
  end

  describe "#solve_part2" do
    subject { described_class.new(endpoint:).solve_part2 }
    let(:endpoint) { "day_7_test" }

    # untestable as the test input does not contain X
    xit "returns the right result" do
      expect(subject).to eql "done2"
    end
  end
end
