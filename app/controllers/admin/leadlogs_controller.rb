class Admin::LeadlogsController < Admin::BaseController
  before_action :set_lead
  
  def create
    @leadlog = @lead.leadlogs.build(leadlog_params)
    @leadlog.user = current_user
    @leadlog.log_type = 'note' if @leadlog.log_type.blank?
    
    if @leadlog.save
      redirect_to admin_lead_path(@lead), notice: 'Nota agregada exitosamente.'
    else
      redirect_to admin_lead_path(@lead), alert: 'Error al agregar la nota.'
    end
  end

  private

  def set_lead
    @lead = Lead.find(params[:lead_id])
  end

  def leadlog_params
    params.require(:leadlog).permit(:content, :log_type)
  end
end