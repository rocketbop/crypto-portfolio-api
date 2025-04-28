class Asset < ApplicationRecord
  belongs_to :asset_type

  validates :quantity, presence: true, numericality: { greater_than: 0 }
  validates :purchase_price_cents, presence: true, numericality: { only_integer: true }
end
