require "rails_helper"

RSpec.describe Die do
  describe "initialization" do
    it "has a type" do
      die = Die.new(6)
      expect(die.type).to eq(6)
    end
  end
end
