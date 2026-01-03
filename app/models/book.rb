class Book < ApplicationRecord
  has_many :copies, dependent: :destroy

  validates :title, :author, presence: true
  validates :isbn, uniqueness: true
end
