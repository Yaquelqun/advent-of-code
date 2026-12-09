# frozen_string_literal: true

require "spec_helper"

RSpec.describe Solvers::PasswordGenerator do
  describe "#solve_part1" do
    subject { described_class.new(endpoint:).solve_part1 }
    let(:endpoint) { "day_8_test" }

    # breakdown of rounds + index covered + content
    # abcde => 0 0-4
    # a => 1 5-5
    # cb => 2 6-7
    # edc => 3 8-10
    # caed => 4 11-14
    # ebcae => 5 15-19
    # cdebca => 6 20-25
    # accdebc => 7 26-32
    # deaccdeb => 8  33-40
    # bedeaccde => 9 41-49
    # acbedeaccd => 10 50-59
    # ceacbedeacc => 11 60-70
    it "returns the right result" do
      expect(subject).to eql "dceacbed"
    end
  end

  
  describe "#solve_part2" do
    subject { described_class.new(endpoint:).solve_part2 }
    let(:endpoint) { "day_8_test" }

    it "returns the right result" do
      expect(subject).to eql "edebcaac"
    end
  end
end
