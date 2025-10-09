class Booking < ApplicationRecord
  belongs_to :lead

  validates :scheduled_date, presence: true
  validates :scheduled_date, comparison: { greater_than_or_equal_to: Date.current, message: "La fecha programada no puede ser en el pasado" },
            on: :create

  enum :status, {
    pending: 0,
    confirmed: 1,
    cancelled: 2,
    completed: 3
  }, prefix: :status, default: :pending

  after_create :notify_lead_booking_created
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

  def notify_lead_booking_created
    # BookingMailer.booking_created(lead, self).deliver_later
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

