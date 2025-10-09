class LeadsController < ApplicationController
  before_action :set_building, only: [:new, :create]
  
  def new
    # Form for lead to register interest in a building
    @lead = @building.leads.build
  end

  def create
    @lead = @building.leads.build(lead_params)
    
    if @lead.save
      if @building.available?
        redirect_to new_lead_booking_path(@lead), 
                    notice: '¡Excelente! Tu edificio tiene servicio disponible. Programa tu instalación.'
      else
        redirect_to root_path, 
                    notice: 'Registro exitoso. Te contactaremos cuando el servicio esté disponible en tu edificio.'
      end
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @lead = Lead.find(params[:id])
  end

  private

  def set_building
    @building = Building.find(params[:building_id])
  end

  def lead_params
    params.require(:lead).permit(:first_name, :last_name, :email, :phone, :interested_plan)
  end
end