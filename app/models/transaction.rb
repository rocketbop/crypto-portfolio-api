class Transaction < ApplicationRecord
  belongs_to :asset
  belongs_to :user

  validates :quantity, presence: true, numericality: { greater_than: 0 }
  validates :purchase_price_cents, presence: true, numericality: { only_integer: true }
end
