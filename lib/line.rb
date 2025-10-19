class Line
  attr_reader :type, :n
  attr_accessor :grid
  def initialize(type, number, grid)
    @type = type
    @n = number
    @grid = grid
  end
end
