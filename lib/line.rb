require_relative 'checker'

class Line
  include Checker
  attr_reader :type, :n
  attr_accessor :grid
  def initialize(type, number, grid)
    @type = type
    @n = number
    @grid = grid
  end

  DIAGONAL = {
    0 => [0, 4, 8],
    1 => [2, 4, 6]
  }

  def indexes
    case @type
    when :row then Array.new(3) { |i| (3 * @n) + i }
    when :column then Array.new(3) { |i| @n + (i * 3) }
    when :diagonal then DIAGONAL[@n]
    end
  end

  def values
    indexes.map { |i| @grid.state[i] }
  end
end
