class Category < ApplicationRecord
  belongs_to :user

  has_many :expenses

  validates :name, presence: true
  validates :kind, inclusion: { in: %w[fixed variable] }
end
