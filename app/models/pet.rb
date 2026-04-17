class Pet < ApplicationRecord
    enum :species, {
        dog:    0,
        cat:    1,
        rabbit: 2,
        parrot: 3,
        hamster: 4
      }

    before_save :clean_arrays

    validates :name, :species, presence: true
    validates :last_visit, comparison: { less_than_or_equal_to: Date.today }
    validates :birth_date, comparison: { less_than_or_equal_to: Date.today }

    def symptoms_input
      symptoms.join(", ")
    end

    def symptoms_input=(value)
      self.symptoms = value.split(",").map(&:strip).reject(&:blank?)
    end

    private

    def clean_arrays
      self.vaccines = vaccines.reject(&:blank?)
    end
end
