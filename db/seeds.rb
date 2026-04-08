# require 'faker'

puts "Cleaning..."
Pet.destroy_all
Vaccine.destroy_all

puts "Seeding vaccines..."
VACCINE_NAMES = [
  "Сказ", "Панлейкопенія", "Калицивіроз", "Ринотрахеїт",
  "Чума м'ясоїдних", "Парвовірус", "Лептоспіроз",
  "Міксоматоз", "Вірусна геморагічна хвороба", "Поліомавірус"
]

VACCINE_NAMES.each do |name|
  Vaccine.create!(name: name)
end

puts "Seeding pets..."
SPECIES = {
  dog:     "Собака",
  cat:     "Кіт",
  rabbit:  "Кролик",
  parrot:  "Папуга",
  hamster: "Хом'як"
}

SYMPTOMS_BY_SPECIES = {
  dog:     ["кашель", "втрата апетиту", "кульгавість", "свербіж", "блювання", "діарея", "летаргія"],
  cat:     ["чхання", "виділення з очей", "втрата ваги", "відмова від їжі", "блювання", "надмірне вилизування"],
  rabbit:  ["відмова від їжі", "діарея", "закреп", "нерухомість", "виділення з носа"],
  parrot:  ["змінений голос", "втрата пір'я", "відмова від їжі", "апатія", "здуття"],
  hamster: ["втрата ваги", "діарея", "облисіння", "летаргія", "тремтіння"]
}

VACCINES_BY_SPECIES = {
  dog:     ["Сказ", "Чума м'ясоїдних", "Парвовірус", "Лептоспіроз"],
  cat: %w[Сказ Панлейкопенія Калицивіроз Ринотрахеїт],
  rabbit:  ["Міксоматоз", "Вірусна геморагічна хвороба"],
  parrot:  ["Поліомавірус"],
  hamster: []
}

10.times do
  species_key = SPECIES.keys.sample
  vaccines    = VACCINES_BY_SPECIES[species_key].sample(rand(0..3))

  Pet.create!(
    name:       Faker::Creature::Animal.name.capitalize,
    species:    species_key,
    birth_date: Faker::Date.between(from: 8.years.ago, to: 1.year.ago),
    weight:     rand(0.5..45.0).round(1),
    symptoms:   SYMPTOMS_BY_SPECIES[species_key].sample(rand(0..3)),
    last_visit: Faker::Date.between(from: 1.year.ago, to: Date.today),
    vaccines:   vaccines
  )
end

puts "Done! Pets: #{Pet.count}, Vaccines: #{Vaccine.count}"
