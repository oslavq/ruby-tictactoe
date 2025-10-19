class Line
  attr_reader :type, :n
  attr_accessor :grid
  def initialize(type, number)
    @type = type
    @n = number
  end
end
