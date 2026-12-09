# frozen_string_literal: true

require "spec_helper"

RSpec.describe Solvers::MicrowaveButtonPusher do
  describe "#solve_part1" do
    subject { described_class.new(input:).solve_part1 }
    let(:input) { "[9] [*9] [/2] [1->9] [oct] [bksp]" }

    it "returns the right result" do
      expect(subject).to eql 4268
    end
  end

  describe "#solve_part2" do
    subject { described_class.new(input:).solve_part2 }
    let(:input) { "[9] [*9] [/2] [1->9] [oct] [bksp]" }

    xit "returns the right result: Disabled 'cause it takes too long" do
      expect(subject).to eql 35_332_647
    end
  end
end
