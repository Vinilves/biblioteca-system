class Copy < ApplicationRecord
  belongs_to :book
  has_one :loan

  enum status: { disponivel: 0, emprestado: 1, manutencao: 2 }
end
