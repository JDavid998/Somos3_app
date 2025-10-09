class Admin::DashboardController < Admin::BaseController
  def index
    @leads_by_stage = Lead.group(:stage).count
    @total_leads = Lead.count
    @total_customers = Customer.count
    @conversion_rate = @total_leads > 0 ? (@total_customers.to_f / @total_leads * 100).round(2) : 0
    @recent_bookings = Booking.includes(:lead).recent.limit(10)
  end
end