# frozen_string_literal: true

require "spec_helper"

RSpec.describe Solvers::ContainerIdParser do
  describe "#solve_part1" do
    subject { described_class.new(endpoint:).solve_part1 }
    let(:endpoint) { "day_1_test" }

    it "returns the right result" do
      expect(subject).to eql 186_276
    end
  end

  describe "#solve_part2" do
    subject { described_class.new(endpoint:).solve_part2 }
    let(:endpoint) { "day_1_test" }

    it "returns the right result" do
      expect(subject).to eql 193_050
    end
  end
end
