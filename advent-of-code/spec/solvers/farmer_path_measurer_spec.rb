# frozen_string_literal: true

require "spec_helper"

RSpec.describe Solvers::FarmerPathMeasurer do
  describe "#solve_part1" do
    subject { described_class.new(endpoint:).solve_part1 }
    let(:endpoints) { { "obbvb" => 16, "roygbv" => "11",
                        "vbgyor" => "30", "vvvvvv" => "35" } }

    endpoints.each do |code, result|
      it "returns the right result for #{code}" do
        expect(subject).to eql result
      end
    end
  end

  describe "#solve_part2" do
    subject { described_class.new(endpoint:).solve_part2 }
    let(:endpoint) { "template_input" }

    it "returns the right result" do
      expect(subject).to eql "done2"
    end
  end
end
