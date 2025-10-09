class Admin::LeadsController < Admin::BaseController
  def index
    @leads = Lead.includes(:building, :bookings)
    @leads = @leads.by_stage(params[:stage]) if params[:stage].present?
    @leads = @leads.recent
    
    # For Kanban view
    @leads_by_stage = {
      new: Lead.stage_new.includes(:building),
      not_viable: Lead.stage_not_viable.includes(:building),
      scheduled: Lead.stage_scheduled.includes(:building), 
      not_interested: Lead.stage_not_interested.includes(:building),
      customer: Lead.stage_customer.includes(:building)
    }
  end

  def show
    @lead = Lead.find(params[:id])
    @leadlogs = @lead.leadlogs.includes(:user).order(created_at: :desc)
  end

  def update
    @lead = Lead.find(params[:id])
    
    # Store previous stage
    previous_stage = @lead.stage
    
    if @lead.update(lead_params)
      # Auto-convert to customer if stage changed to customer and not already a customer
      if @lead.stage_customer? && previous_stage != 'customer' && !@lead.is_customer?
        customer = Customer.create!(
          lead: @lead,
          plan: @lead.interested_plan,
          monthly_fee: calculate_plan_price(@lead.interested_plan),
          start_date: Date.current,
          status: :active
        )
        
        # Log the automatic conversion
        @lead.leadlogs.create!(
          user: current_user,
          content: "Lead convertido automáticamente a cliente. Plan: #{@lead.interested_plan}, Precio: #{customer.monthly_fee}",
          log_type: 'system'
        )
        
        success_message = 'Lead actualizado y convertido a cliente exitosamente.'
      else
        success_message = 'Lead actualizado exitosamente.'
      end
      
      # Respond based on request format
      respond_to do |format|
        format.html { redirect_to admin_lead_path(@lead), notice: success_message }
        format.turbo_stream { 
          flash.now[:notice] = success_message
          redirect_to admin_leads_path 
        }
        format.json { 
          render json: { 
            status: 'success', 
            message: success_message,
            lead: {
              id: @lead.id,
              stage: @lead.stage,
              is_customer: @lead.is_customer?
            }
          } 
        }
      end
    else
      respond_to do |format|
        format.html { redirect_to admin_lead_path(@lead), alert: 'Error al actualizar el lead.' }
        format.turbo_stream { redirect_to admin_leads_path }
        format.json { render json: { status: 'error', message: 'Error al actualizar el lead.' } }
      end
    end
  end

  def convert_to_customer
    @lead = Lead.find(params[:id])
    
    if @lead.stage_customer? && !@lead.is_customer?
      customer = Customer.create!(
        lead: @lead,
        plan: @lead.interested_plan,
        monthly_fee: calculate_plan_price(@lead.interested_plan),
        start_date: Date.current,
        status: :active
      )
      
      # Log the conversion
      @lead.leadlogs.create!(
        user: current_user,
        content: "Lead convertido a cliente. Plan: #{@lead.interested_plan}, Precio: #{customer.monthly_fee}",
        log_type: 'system'
      )
      
      redirect_to admin_lead_path(@lead), notice: 'Lead convertido a cliente exitosamente.'
    elsif @lead.is_customer?
      redirect_to admin_lead_path(@lead), alert: 'Este lead ya es un cliente activo.'
    else
      redirect_to admin_lead_path(@lead), alert: 'Solo se pueden convertir leads en stage Customer.'
    end
  end
  end

  private

  def lead_params
    params.require(:lead).permit(:stage)
  end

  def calculate_plan_price(plan)
    case plan
    when 'essential' then 60000
    when 'pro' then 120000
    when 'enterprise' then 500000
    else 0
    end
  end
