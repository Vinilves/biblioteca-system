class Loan < ApplicationRecord
  belongs_to :user
  belongs_to :copy

  enum status: { ativo: 0, devolvido: 1, atrasado: 2 }

  validate :copy_must_be_available

  after_create :mark_copy_as_emprestado

  def copy_must_be_available
    errors.add(:copy, "não disponível") unless copy.disponivel?
  end

  def mark_copy_as_emprestado
    copy.update(status: :emprestado)
  end

  def return!
    update(status: :devolvido, return_date: Date.today)
    copy.update(status: :disponivel)
  end
end
