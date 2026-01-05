class Book < ApplicationRecord
  has_many :copies, dependent: :destroy

  validates :title, :author, presence: true
  validates :isbn, uniqueness: true

  before_destroy :cannot_destroy_with_active_loans

  private

  def cannot_destroy_with_active_loans
    if copies.joins(:loan).where(loans: { status: :ativo }).exists?
      errors.add(:base, "Livro possui empréstimos ativos")
      throw :abort
    end
  end
end
