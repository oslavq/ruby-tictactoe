require_relative 'line'

class Grid
  SYMBOLS = ['.', 'X', 'O']
  attr_reader :state
  def initialize
    @state = Array.new(9, 0)
  end

  def cast (symbol, position)
    @state[position] = symbol
  end

  def line(type, number)
    Line.new type, number, self
  end

  # all lines on which i is on
  def lines(i)
    l = Array.new

    l.push line(:row, i/3)
    l.push line(:column, i%3)

    if i == 4
      l.push line(:diagonal, 0), line(:diagonal, 1)
    elsif i % 4 == 0
      l.push line(:diagonal, 0)
    elsif i % 2 == 0
      l.push line(:diagonal, 1)
    end

    l
  end

  def win?(i)
    lines(i).map { |l| l.check? }.any?
  end

  def render
    3.times do |i|
      row = line(:row, i).values
      row.map! { |s| SYMBOLS[s] }
      row.each { |s| print "#{s}\t" }
      print "\n"
    end
  end

  def empty_spot?(idx)
    @state[idx] == 0
  end
end