class Asset < ApplicationRecord
  belongs_to :asset_type
  belongs_to :user

  has_many :transactions, dependent: :destroy

  delegate :name, :symbol, to: :asset_type

  def market_value
    ((quantity * market_price) / 100.0).round(2)
  end

  def quantity
    transactions.sum(&:quantity)
  end

  private

  def market_price
    (Prices.for(name).to_f * 100)
  end
end
