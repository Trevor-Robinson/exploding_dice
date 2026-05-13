class Die
  attr_reader :sides

  VALID_SIDES = [ 4, 6, 8, 10, 12, 20 ].freeze

  def initialize(sides)
    raise ArgumentError, "#{sides} is not a valid die type" unless VALID_SIDES.include?(sides)
    @sides = sides
  end

  def roll
    rand(1..@sides)
  end

  def explodes?(result)
    result == @sides
  end

  def explode_up
    VALID_SIDES.fetch((VALID_SIDES.index(@sides)+1), VALID_SIDES.last)
  end
end
