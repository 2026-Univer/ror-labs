json.extract! pet, :id, :name, :species, :birth_date, :weight, :symptoms, :last_visit, :created_at, :updated_at
json.url pet_url(pet, format: :json)
