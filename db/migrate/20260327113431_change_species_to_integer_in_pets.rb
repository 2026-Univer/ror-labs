class ChangeSpeciesToIntegerInPets < ActiveRecord::Migration[8.0]
  def change
    change_column :pets, :species, :integer,
    using: 'species::integer',
    default: 0,
    null: false
  end
end
