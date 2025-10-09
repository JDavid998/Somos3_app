class Customer < ApplicationRecord
  belongs_to :lead

  validates :plan, :monthly_fee, :start_date, presence: true
  validates :monthly_fee, numericality: { greater_than: 0 }

  enum :status, {
    active: 0,
    suspended: 1,
    cancelled: 2
  }, prefix: :status, default: :active
end
