module PetsHelper
  def birthday_badge(pet)
    return unless pet.birth_date&.month == Date.today.month

    tag.span class: "badge bg-warning text-dark ms-2" do
      "🎂 День народження цього місяця!"
    end
  end
end