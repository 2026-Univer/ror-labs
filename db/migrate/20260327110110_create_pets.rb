class CreatePets < ActiveRecord::Migration[8.0]
  def change
    create_table :pets do |t|
      t.string :name,   null: false
      t.string :species, null: false
      t.date :birth_date
      t.decimal :weight,  precision: 5, scale: 2
      t.string :symptoms, array: true, default: []
      t.jsonb :vaccines, default: []
      t.date :last_visit

      t.timestamps
    end
  end
end
