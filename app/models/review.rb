class Review < ApplicationRecord
  # Associations
  belongs_to :user
  belongs_to :item

  # Validations
  validates :rating, presence: true, inclusion: { in: 1..5 }
  validates :comment, presence: true, length: { minimum: 10 }
  validate :user_has_completed_booking

  private

  def user_has_completed_booking
    return if item.nil? || user.nil?

    # Check if user has a completed booking for this item
    completed_booking = item.bookings.where(user: user).where("end_date < ?", Date.today).exists?

    unless completed_booking
      errors.add(:base, "You can only review items you've rented")
    end
  end
end
