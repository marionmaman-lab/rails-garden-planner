class Garden < ApplicationRecord
  has_many :plantings, dependent: :destroy
  has_many :plants, through: :plantings
  has_one_attached :photo
  validates :name, presence: true, uniqueness: true
end
