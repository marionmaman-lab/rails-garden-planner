class Garden < ApplicationRecord
  has_many :plantings, dependent: :destroy
  has_many :plants, through: :plantings
  validates :name, presence: true, uniqueness: true
end
