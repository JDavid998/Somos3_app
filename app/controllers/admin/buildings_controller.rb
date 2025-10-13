class Admin::BuildingsController < Admin::BaseController
  before_action :set_building, only: [:show, :edit, :update, :destroy, :enable, :disable]

  def index
    @pending_buildings = Building.where(available: false).order(created_at: :desc)
    @enabled_buildings = Building.where(available: true).order(:name)
    @all_buildings = Building.all.order(:name)
  end

  def show
    @leads = @building.leads.order(created_at: :desc).limit(10)
    @leads_count = @building.leads.count
    @bookings_count = @building.leads.joins(:bookings).count
  end

  def new
    @building = Building.new
  end

  def create
    @building = Building.new(building_params)
    @building.available = true # Los edificios creados por admin están habilitados por defecto

    if @building.save
      redirect_to admin_buildings_path, notice: 'Edificio creado exitosamente y habilitado para recibir solicitudes.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @building.update(building_params)
      redirect_to admin_building_path(@building), notice: 'Edificio actualizado exitosamente.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if @building.leads.any?
      redirect_to admin_buildings_path, alert: 'No se puede eliminar un edificio que tiene leads asociados.'
    else
      @building.destroy
      redirect_to admin_buildings_path, notice: 'Edificio eliminado exitosamente.'
    end
  end

  def enable
    @building.update(available: true)
    redirect_to admin_buildings_path, notice: "Edificio '#{@building.name}' habilitado exitosamente."
  end

  def disable
    @building.update(available: false)
    redirect_to admin_buildings_path, notice: "Edificio '#{@building.name}' deshabilitado."
  end

  private

  def set_building
    @building = Building.find(params[:id])
  end

  def building_params
    params.require(:building).permit(:name, :address, :city, :state, :zip_code, :available)
  end
end