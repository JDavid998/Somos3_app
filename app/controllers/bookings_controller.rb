class BookingsController < ApplicationController
  before_action :set_lead, only: [:new, :create]
  
  def new
    
    @booking = @lead.bookings.build
    
    unless @lead.can_book_installation?
      redirect_to root_path, alert: 'No puedes programar una instalación en este momento.'
    end
  end

  def create
    @booking = @lead.bookings.build(booking_params)
    
    if @booking.save
      redirect_to booking_path(@booking), 
                  notice: 'Instalación programada exitosamente. Recibirás un email de confirmación.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @booking = Booking.find(params[:id])
    @lead = @booking.lead  # Obtenemos el lead desde el booking
  end

  def update
    @booking = Booking.find(params[:id])
    
    if @booking.update(booking_params)
      redirect_to @booking, notice: 'Booking actualizado exitosamente.'
    else
      redirect_to @booking, alert: 'Error al actualizar el booking.'
    end
  end

  private

  def set_lead
    @lead = Lead.find(params[:lead_id])
  end

  def booking_params
    params.require(:booking).permit(:scheduled_date, :scheduled_time, :notes, :status)
  end
end