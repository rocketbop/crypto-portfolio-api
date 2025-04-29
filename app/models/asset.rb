class Asset < ApplicationRecord
  belongs_to :asset_type
  belongs_to :user

  has_many :transactions, dependent: :destroy

  delegate :name, to: :asset_type

  # def market_value
  #   market_price = (Prices.for(name).to_f * 100).to_i
  #   ((quantity * market_price) / 100).round(2)
  # end

  def quantity
    transactions.sum(&:quantity)
  end
end
