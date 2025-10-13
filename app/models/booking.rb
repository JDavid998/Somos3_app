class Booking < ApplicationRecord
  belongs_to :lead

  validates :scheduled_date, presence: true
  validates :scheduled_date, comparison: { greater_than: Date.current, message: "La fecha programada debe ser a partir de mañana" },
            on: :create
  validates :scheduled_time, presence: true
  validate :scheduled_time_within_business_hours

  enum :status, {
    pending: 0,
    confirmed: 1,
    cancelled: 2,
    completed: 3
  }, prefix: :status, default: :pending

  after_create :send_booking_created_email
  after_update :notify_lead_booking_completed, if: :saved_change_to_status?
  after_update :update_lead_stage, if: :saved_change_to_status?

  scope :upcoming, -> { where(status: [:pending, :confirmed]).where("scheduled_date >= ?", Date.current).order(:scheduled_date, :scheduled_time) }
  scope :past, -> { where('scheduled_date < ?', Date.current) }
  scope :recent, -> { order(created_at: :desc) }
  scope :active, -> { where(status: [:pending, :confirmed]) }
  
  def full_scheduled_datetime
    return scheduled_date.to_s unless scheduled_time
    "#{scheduled_date.strftime('%d/%m/%Y')} a las #{scheduled_time.strftime('%H:%M')}"
  end

  def can_be_cancelled?
    status_pending? || status_confirmed?
  end

  def can_be_completed?
    status_pending? || status_confirmed?
  end

  def complete!(technician:)
    return false unless can_be_completed?
    update(status: :completed, completed_at: Time.current, technician_name: technician)
  end

  private
  
  def scheduled_time_within_business_hours
    return unless scheduled_time
    
    time_hour = scheduled_time.hour
    time_minute = scheduled_time.min
    
    # Convertir a minutos desde medianoche para facilitar comparación
    scheduled_minutes = time_hour * 60 + time_minute
    start_minutes = 8 * 60  # 8:00 AM
    end_minutes = 17 * 60   # 5:00 PM
    
    if scheduled_minutes < start_minutes || scheduled_minutes > end_minutes
      errors.add(:scheduled_time, "debe estar entre las 8:00 AM y 5:00 PM")
    end
  end
  
  def send_booking_created_email
    BookingMailer.booking_created(self).deliver_now
  end

  def notify_lead_booking_completed
    case status
    when 'confirmed'
       # BookingMailer.booking_confirmed(lead, self).deliver_later
    when 'cancelled'
        # BookingMailer.booking_cancelled(lead, self).deliver_later
    when 'completed'
        # BookingMailer.booking_completed(lead, self).deliver_later
    end
  end

  def update_lead_stage
    return unless status_completed? 

    lead.update(stage: :scheduled) if lead.stage_new?
  end
end

