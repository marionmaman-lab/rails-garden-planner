class CreatePlants < ActiveRecord::Migration[8.1]
  def change
    create_table :plants do |t|
      t.string :name
      t.string :description
      t.string :instruction
      t.integer :difficulty

      t.timestamps
    end
  end
end
