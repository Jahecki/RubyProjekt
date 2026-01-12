class Trip < ApplicationRecord
  belongs_to :user

  validates :destination, presence: true
  validates :start_date, presence: true
  validates :end_date, presence: true
  validate :end_date_after_start_date

  private

  def end_date_after_start_date
    return if end_date.blank? || start_date.blank?

    if end_date < start_date
      errors.add(:end_date, "nie może być wcześniejsza niż data rozpoczęcia")
    end
  end
end
