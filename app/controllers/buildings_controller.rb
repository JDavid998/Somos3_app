class BuildingsController < ApplicationController
  def search
    # Search for buildings where Somos internet is available
    @building = nil
    @all_buildings = Building.where(available: true).limit(12) # Mostrar edificios disponibles
    
    if params[:address].present?
      @building = Building.find_by(
        address: params[:address], 
        city: params[:city], 
        state: params[:state]
      )
    end
    
    # Si viene un building_id específico, mostrarlo directamente
    if params[:building_id].present?
      @selected_building = Building.find_by(id: params[:building_id])
    end
  end

  def new
    # Form to register a new building if not available yet
    @building = Building.new
  end

  def create
    @building = Building.new(building_params)
    @building.available = false # New buildings start as not available
    
    if @building.save
      redirect_to new_building_lead_path(@building), 
                  notice: 'Edificio registrado exitosamente. Ahora puedes registrarte como lead.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def building_params
    params.require(:building).permit(:name, :address, :city, :state)
  end
end