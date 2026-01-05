class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  enum :role, { admin: 0, bibliotecario: 1, leitor: 2 }

  after_initialize :set_default_role, if: :new_record?

  has_many :loans

  def has_open_fines?
    loans.ativo.any?(&:overdue?) || loans.atrasado.any?
  end

  private

  def set_default_role
    self.role ||= :leitor
  end
end
