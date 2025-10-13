class Lead < ApplicationRecord
  belongs_to :building
  has_many :leadlogs, dependent: :destroy
  has_many :bookings, dependent: :destroy
  has_one :customer, dependent: :destroy  

  validates :first_name, :last_name, :email, :phone, presence: true
  validates :email, uniqueness: { scope: :building_id, message: "Ya existe un email registrado en este edificio" }, 
                   format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :phone, format: { with: /\A[\+]?[\d\s\-\(\)]{7,20}\z/, message: "Numero de telefono invalido" }
  validates :interested_plan, inclusion: { in: %w[essential pro enterprise], message: "%{value} no es un plan valido" }

  enum :stage, {
    new: 0,             
    not_viable: 1,
    scheduled: 2,
    not_interested: 3,
    customer: 4  
  }, prefix: :stage, default: :new  

  after_update :track_stage_change, if: :saved_change_to_stage?
  after_update :send_stage_change_email, if: :saved_change_to_stage?
  after_create :initialize_stage_timestamp

  scope :by_stage, ->(stage) { where(stage: stage) }
  scope :recent, -> { order(created_at: :desc) }

  def full_name
    "#{first_name} #{last_name}"
  end

  def can_book_installation?  
    building.available? && (stage_new? || stage_scheduled?)  
  end

  def is_customer?  
    customer.present?
  end

  def convert_to_customer!(plan_price, user = nil)
    return false if is_customer?
    
    transaction do
      customer = Customer.create!(
        lead: self,
        plan: interested_plan,
        monthly_fee: plan_price,
        start_date: Date.current,
        status: :active
      )
      
    
      update!(stage: :customer) unless stage_customer?
      
    
      if user
        leadlogs.create!(
          user: user,
          content: "Lead convertido a cliente automáticamente. Plan: #{interested_plan}, Precio: #{plan_price}",
          log_type: 'system'
        )
      end
    end

    true
  rescue => e
    Rails.logger.error "Error al convertir lead en cliente: #{e.message}"
    false
  end

  def monthly_revenue
    customer&.monthly_fee || 0
  end

  private

  def send_stage_change_email
    LeadMailer.lead_stage_changed(self).deliver_now
  end
  def initialize_stage_timestamp  
    update_column(:created_at_stage, created_at)
  end

  def track_stage_change
    update_column(:created_at_stage, Time.current)
    
  end

  def should_notify_stage_change?
    %w[scheduled not_viable customer].include?(stage)  
  end
end