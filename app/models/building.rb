class Building < ApplicationRecord
  has_many :leads, dependent: :destroy
  has_many :bookings, through: :leads

  validates :address, presence: true, uniqueness: { scope: [:city, :state]}
  validates :name, :city, :state, presence: true
  validates :available, inclusion: { in: [true, false] }

  scope :available, -> { where(available: true) }
  scope :not_available, -> { where(available: false) }

  def full_address
    "#{address}, #{city}, #{state}"
  end

  def service_status
    available ? "Servicio disponible" : "Servicio no disponible"
  end

end
