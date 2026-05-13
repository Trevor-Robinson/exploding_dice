require "rails_helper"

RSpec.describe Die do
  describe "initialization" do
    it "has sides" do
      die = Die.new(6)
      expect(die.sides).to eq(6)
    end
    it "can have sides 4, 6, 8, 10, 12, or 20" do
      expect { Die.new(4) }.not_to raise_error
      expect { Die.new(6) }.not_to raise_error
      expect { Die.new(8) }.not_to raise_error
      expect { Die.new(10) }.not_to raise_error
      expect { Die.new(12) }.not_to raise_error
      expect { Die.new(20) }.not_to raise_error
    end
    it "cannot have any other sides" do
      expect { Die.new(1) }.to raise_error(ArgumentError)
    end
  end
  describe "methods" do
    it "can be rolled" do
      die = Die.new(4)

      expect(die.roll).to be_between(1, 4).inclusive
    end

    it "can check for exploding" do
      die = Die.new(4)

      expect(die.explodes?(4)).to be true
      expect(die.explodes?(3)).to be false
    end

    it "can explode up" do
      die = Die.new(4)

      expect(die.explode_up).to eq(6)
    end

    it "explode up returns 20 when already a d20" do
      die = Die.new(20)

      expect(die.explode_up).to eq(20)
    end
  end
end
