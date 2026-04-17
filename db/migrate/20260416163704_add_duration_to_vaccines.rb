class AddDurationToVaccines < ActiveRecord::Migration[8.0]
  def change
    add_column :vaccines, :duration_months, :integer, null: false, default: 1
    add_index :vaccines, :name, unique: true
  end
end
