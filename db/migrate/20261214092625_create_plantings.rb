class CreatePlantings < ActiveRecord::Migration[8.1]
  def change
    create_table :plantings do |t|
      t.text :comment
      t.references :garden, null: false, foreign_key: true
      t.references :plant, null: false, foreign_key: true

      t.timestamps
    end
  end
end
