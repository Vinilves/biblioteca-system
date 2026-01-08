class Copy < ApplicationRecord
  belongs_to :book
  has_one :loan

  enum :status, { disponivel: 0, emprestado: 1, manutencao: 2 }

  validates :code, presence: true, uniqueness: true

  before_destroy :cannot_destroy_if_loaned

  def cannot_destroy_if_loaned
    if loan&.ativo?
      errors.add(:base, "Exemplar está emprestado")
      throw :abort
    end
  end
end
