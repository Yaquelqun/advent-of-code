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
    subject { described_class.new(endpoint:).solve_part2('SHOVEL') }
    let(:endpoint) { "day_7_test" }

    # We don't have a X in the test data, but we do have shovel
    # and i'm using a new method with z3 soooo
    it "returns the right result" do
      expect(subject).to eql "10185,13797"
    end
  end
end
