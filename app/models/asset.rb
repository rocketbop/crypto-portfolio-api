class Asset < ApplicationRecord
  belongs_to :asset_type
  belongs_to :user

  validates :quantity, presence: true, numericality: { greater_than: 0 }
  validates :purchase_price_cents, presence: true, numericality: { only_integer: true }

  delegate :name, to: :asset_type

  def market_value
    market_price = (Prices.for(name).to_f * 100).to_i
    ((quantity * market_price) / 100).round(2)
  end
end
