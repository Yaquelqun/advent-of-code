module Helpers
  # Build an exhaustive hash where keys are nodes and
  # values are all links
  class AirfieldGrid
    attr_reader :grid

    def initialize(raw_links)
      @grid = Hash.new([])

      raw_links.each do |origin, targets|
        targets.each do |target|
          @grid[origin] += [target]
          @grid [target] += [origin]
        end
      end

      @grid.transform_values!(&:uniq)
    end

    # corners are the only points with only 2 neighbours
    def corners
      @corners ||= grid.select { _2.size == 2 }.keys
    end
  end
end
