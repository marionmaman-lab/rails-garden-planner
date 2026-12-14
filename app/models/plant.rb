class Plant < ApplicationRecord
  has_many :planting, dependent: :restrict_with_error
  validates :name, presence: true, uniqueness: true,
  validates :difficulty, inclusion: { in: 1..5 }
end
