class Player
  @@players = 0
  attr_reader :name, :symbol
  def initialize(name)
    @@players += 1

    @name = name
    @symbol = @@players
  end

  def self.land
    puts "Player num. #{@@players}, welcome to the game, what is your name?"
    new gets.chomp
  end
end