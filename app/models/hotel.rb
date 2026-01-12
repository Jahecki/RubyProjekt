class Hotel < ApplicationRecord
  serialize :amenities, coder: JSON
  
  validates :name, presence: true
  validates :price_per_night, numericality: { greater_than: 0 }
end
