class Booking < ApplicationRecord
  # Associations
  belongs_to :user
  belongs_to :item

  # Validations
  validates :start_date, presence: true
  validates :end_date, presence: true
  validate :end_date_after_start_date
  validate :item_available

  # Callbacks
  before_save :calculate_total_price

  private

  def end_date_after_start_date
    return if end_date.blank? || start_date.blank?

    if end_date <= start_date
      errors.add(:end_date, "must be after the start date")
    end
  end

  def item_available
    return if item.nil? || start_date.blank? || end_date.blank?

    unless item.available?(start_date, end_date)
      errors.add(:base, "Item is not available for these dates")
    end
  end

  def calculate_total_price
    return if start_date.blank? || end_date.blank? || item.nil?

    days = (end_date - start_date).to_i
    self.total_price = days * item.price_per_day
  end
end
