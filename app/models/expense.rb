class Expense < ApplicationRecord
  belongs_to :user
  belongs_to :category

  enum frequency: { monthly: 0, daily: 1 }

  validates :amount, presence: true, numericality: { greater_than: 0 }
  validates :reference_month, presence: true
  validates :frequency, presence: true

  validate :expense_date_required_for_daily

  before_validation :set_reference_month_for_daily

  private

  def expense_date_required_for_daily
    if daily? && expense_date.blank?
      errors.add(:expense_date, "is required for daily expenses")
    end
  end

  def set_reference_month_for_daily
    if daily? && expense_date.present?
      self.reference_month = expense_date.strftime("%Y-%m")
    end
  end
end
