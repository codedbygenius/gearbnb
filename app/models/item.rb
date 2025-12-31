class Item < ApplicationRecord
  # Associations
  belongs_to :user
  has_many :bookings, dependent: :destroy
  has_many :reviews, dependent: :destroy
  has_many_attached :photos

  # Validations
  validates :title, presence: true
  validates :description, presence: true, length: { minimum: 20 }
  validates :price_per_day, presence: true, numericality: { greater_than: 0 }
  validates :location, presence: true
  validates :category, presence: true, inclusion: {
    in: ['Camera', 'Drone', 'Audio', 'Lighting', 'Other']
  }

  # Geocoding (we'll add this later with Mapbox)
  geocoded_by :location
  after_validation :geocode, if: :will_save_change_to_location?

  # Check if item is available for given dates
  def available?(start_date, end_date)
    bookings.where("start_date < ? AND end_date > ?", end_date, start_date).empty?
  end
end
