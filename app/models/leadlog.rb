class Leadlog < ApplicationRecord
  belongs_to :lead
  belongs_to :user, optional: true

  validates :content, presence: { message: "El contenido del log no puede estar vacio" }
  validates :content, length: {maximum: 1000, message: "El contenido del log no puede exceder 1000 caracteres" }
  validates :log_type, inclusion: { in: %w[note call email meeting status_change system], message: "%{value} no es un tipo de log valido", allow_nil: true }

  scope :recent, -> { order(created_at: :desc) }
  scope :oldest, -> { order(created_at: :asc) }
  scope :by_type, ->(type) { where(log_type: type) }
  scope :system_logs, -> { where(log_type: 'system') }
  scope :user_logs, -> { where.not(log_type: 'system') }

  def created_by
    user.email
  end

  def short_content
    content.length > 100 ? "#{content[0..97]}..." : content
  end

  def log_icon_path
    case log_type
    when 'note'
      'icons/notas.png'
    when 'call'
      'icons/llamada.png'
    when 'email'
      'icons/email.png'
    when 'meeting'
      'icons/reunion.png'
    when 'status_change'
      'icons/refrescar.png'
    when 'system'
      'icons/config.png'
    else
      'icons/notas.png'
    end
  end

  def monthly_revenue
    customer&.monthly_fee || 0
  end
end
