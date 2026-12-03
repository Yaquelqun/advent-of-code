# frozen_string_literal: true

require "spec_helper"

RSpec.describe Solvers::SquareFinder do
  describe "#solve_part1" do
    {
      "#...#\n.....\n.....\n.....\n#...#" => [1, "corner"],
      ".#..#\n.....\n.....\n.#..#\n....." => [1, "deported"],
      ".....\n.....\n.##..\n.##..\n....." => [1, "center"],
      "#.###\n.##.#\n##.##\n.#.#.\n.##.#" => [1, "messy"],
      "#..#\n.##.\n.##.\n#..#" => [2, "corner and center"],
      "#...#\n.....\n..#.#\n.....\n#.#.#" => [2, "corner and deported"],
      "#...#..\n.......\n..#...#\n.......\n#...#..\n.......\n..#...#" => [2, "weaved"],
      ".##..\n.##.#\n.....\n#.##.\n..##." => [2, "alternated"],
      "#.#.#\n.....\n#.#.#\n.....\n#.#.#" => [5, "mix"],
      "#####\n#####\n#####\n#####\n#####" => [30, "full"]
    }.each do |input, answer|
      it "returns the right result for the #{answer.last} grid" do
        expect(described_class.new(input:).solve_part1).to eql answer.first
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
