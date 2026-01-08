class Loan < ApplicationRecord
  belongs_to :user
  belongs_to :copy

  enum :status, { ativo: 0, devolvido: 1, atrasado: 2 }

  DAILY_FINE = 2.0

  validates :due_date, presence: true
  validates :copy, presence: true
  validate :copy_must_be_available
  before_validation :set_default_dates, on: :create

  after_create :mark_copy_as_emprestado
  before_destroy :prevent_destroy_if_active

  def overdue?
    ativo? && Date.current > due_date
  end

  def days_late
    return 0 unless overdue?
    (Date.current - due_date).to_i
  end

  def fine
    days_late * DAILY_FINE
  end

  def update_status_if_overdue!
    update(status: :atrasado) if overdue?
  end

  def devolver!
    update(status: :devolvido, return_date: Date.current)
    copy.update(status: :disponivel)
  end

  private

  def copy_must_be_available
    return unless copy
    errors.add(:copy, "não disponível") unless copy.disponivel?
  end

  def mark_copy_as_emprestado
    copy.update(status: :emprestado)
  end

  def prevent_destroy_if_active
  if ativo? || atrasado?
    errors.add(:base, "Empréstimo ativo ou atrasado não pode ser excluído")
    throw :abort
  end
  end
  
  def set_default_dates
      self.loan_date ||= Date.current
      self.due_date  ||= Date.current + 7.days
      self.status    ||= :ativo
  end
end
