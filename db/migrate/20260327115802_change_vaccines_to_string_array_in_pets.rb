class ChangeVaccinesToStringArrayInPets < ActiveRecord::Migration[8.0]
  def change
    remove_column :pets, :vaccines, :jsonb
    add_column :pets, :vaccines, :string, array: true, default: []
  end
end
