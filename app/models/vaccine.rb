class Vaccine < ApplicationRecord
  validates :name, presence: true, uniqueness: true
  validates :duration_months, presence: true, numericality: { greater_than: 0 }
end
