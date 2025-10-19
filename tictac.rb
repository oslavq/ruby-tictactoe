require_relative 'lib/player'
require_relative 'lib/grid'
grid = Grid.new
players = Array.new(2) { |_| Player.land }

def get_user_input(player)
  puts "It's #{player.name}'s turn. Where do they wish to cast their symbol?"
  gets.chomp.to_i
end

9.times do |i|
  grid.render
  turn = players[i % 2]
  input = get_user_input turn
  grid.cast turn.symbol, input

  if grid.win? input
    grid.render
    puts "#{turn.name} wins!"
    break
  end

  if i == 8
    put "it's a tie"
  end
end