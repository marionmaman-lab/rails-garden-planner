class Planting < ApplicationRecord
  belongs_to :garden
  belongs_to :plant
  validates :plant_id, uniqueness: { scope: :garden_id }
  validates :comment, length: { minimum: 6 }
end
