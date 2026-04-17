class Admin::PetsController < Admin::BaseController
  before_action :set_pet, only: %i[ show edit update destroy ]
  before_action :set_vaccine_options, only: [:new, :edit, :create, :update]

  def index
    @pets = Pet.all
    @pets = if params[:species].present?
              Pet.where(species: params[:species])
    else
              Pet.all
    end
  end

  def show
  end

  def new
    @pet = Pet.new
  end

  def edit
  end

  def create
    @pet = Pet.new(pet_params)

    if @pet.save
      redirect_to [:admin, @pet], notice: "Pet was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @pet.update(pet_params)
      redirect_to [:admin, @pet], notice: "Pet was successfully updated.", status: :see_other
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @pet.destroy!

    redirect_to pets_path, notice: "Pet was successfully destroyed.", status: :see_other
  end

  def statistics
    @stats = Pet.group(:species).count
    @visits_by_day = Pet.where.not(last_visit: nil)
                        .group(:last_visit)
                        .count
                        .group_by { |date, _| date.strftime("%Y-%m") }
                        .transform_values { |entries| entries.sort.to_h }
                        .sort
                        .to_h
    @vaccines_stats = Pet.all.flat_map(&:vaccines).compact.tally.sort_by { |_, v| -v }.to_h
  end

  private

  def set_pet
    @pet = Pet.find(params.expect(:id))
  end

  def pet_params
    params.expect(pet: [:name, :species, :birth_date, :weight, :last_visit,
                        :symptoms_input, vaccines: []]).tap do |p|
      p[:vaccines]&.reject!(&:blank?)
    end
  end

  def set_vaccine_options
    @vaccine_options = Vaccine.order(:name).pluck(:name)
  end
end
