class CreateGardens < ActiveRecord::Migration[8.1]
  def change
    create_table :gardens do |t|
      t.string :name

      t.timestamps
    end
  end
end
