require_relative 'line'

class Grid
  attr_reader :state
  def initialize
    @state = Array.new(9, 0)
  end

  def cast (symbol, position)
    @state[position] = symbol
  end

  def line(type, number)
    line = Line.new type, number
    line.grid = self

    line
  end
end