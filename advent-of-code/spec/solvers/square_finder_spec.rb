# frozen_string_literal: true

require "spec_helper"

RSpec.describe Solvers::SquareFinder do
  describe "#solve_part1" do
    {
      ["#...#", ".....", ".....", ".....", "#...#"] => [1, "corner"],
      [".#..#", ".....", ".....", ".#..#", "....."] => [1, "deported"],
      [".....", ".....", ".##..", ".##..", "....."] => [1, "center"],
      ["#.###", ".##.#", "##.##", ".#.#.", ".##.#"] => [1, "messy"],
      ["#..#", ".##.", ".##.", "#..#"] => [2, "corner_and_center"],
      ["#...#", ".....", "..#.#", ".....", "#.#.#"] => [2, "corner_and_deported"],
      ["#...#..", ".......", "..#...#", ".......", "#...#..", ".......", "..#...#"] => [2, "weaved"],
      [".##..", ".##.#", ".....", "#.##.", "..##."] => [2, "alternated"],
      ["#.#.#", ".....", "#.#.#", ".....", "#.#.#"] => [5, "mix"],
      ["#####", "#####", "#####", "#####", "#####"] => [30, "full"]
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
