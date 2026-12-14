class Plant < ApplicationRecord
  has_many :plantings, dependent: :restrict_with_error
  validates :name, presence: true, uniqueness: true
  validates :description, presence: true, uniqueness: true
  validates :difficulty, inclusion: { in: 1..5 }
end
