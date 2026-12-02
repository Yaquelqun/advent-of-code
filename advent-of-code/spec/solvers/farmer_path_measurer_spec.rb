# frozen_string_literal: true

require "spec_helper"

RSpec.describe Solvers::FarmerPathMeasurer do
  describe "#solve_part1" do
    subject {}

    { "obbvb" => 16, "roygbv" => 11,
      "vbgyor" => 30, "vvvvvv" => 35 }.each do |code, result|
      it "returns the right result for code #{code}" do
        expect(described_class.new(input: code).solve_part1).to eql result
      end
    end
  end

  describe "#solve_part2" do
    subject { described_class.new(input:).solve_part2 }
    let(:input) { "rybryb" }
    { "rybryb" => 32, "vrvbvg" => 33,
      "groovyyoyo" => 55, "roygbvroygbvroygbv" => 103 }.each do |code, result|
      it "returns the right result for code #{code}" do
        expect(described_class.new(input: code).solve_part2).to eql result
      end
    end
  end
end
