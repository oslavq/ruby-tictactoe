class Player
  @@players = 0
  attr_reader :name, :symbol
  def initialize(name)
    @@players += 1

    @name = name
    @symbol = @@players
  end
end