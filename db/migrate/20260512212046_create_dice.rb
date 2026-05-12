class CreateDice < ActiveRecord::Migration[8.1]
  def change
    create_table :dices do |t|
      t.integer :type

      t.timestamps
    end
  end
end
