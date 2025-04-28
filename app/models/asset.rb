class Asset < ApplicationRecord
  belongs_to :asset_type
  belongs_to :user

  validates :quantity, presence: true, numericality: { greater_than: 0 }
  validates :purchase_price_cents, presence: true, numericality: { only_integer: true }

  delegate :name, to: :asset_type
end
