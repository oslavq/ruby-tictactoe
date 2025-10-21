require_relative 'lib/player'
require_relative 'lib/grid'
grid = Grid.new
players = Array.new(2) { |_| Player.land }

def get_user_input(player, grid)
  puts "It's #{player.name}'s turn. Where do they wish to cast their symbol?"
  loop do
    input = gets&.chomp
    
    if input.nil? || input.empty?
      puts "please enter a number"
      next
    end

    if !input.match?(/^\d+$/)
      puts "enter a digit"
      next
    end

    num = input.to_i

    if !(0..8).include?(num)
      puts "enter a digit between 0-8"
      next
    end

    if !grid.empty_spot? num
      puts "this spot is already taken"
      next
    end

    return num
  end
end

9.times do |i|
  grid.render
  turn = players[i % 2]
  input = get_user_input turn, grid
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