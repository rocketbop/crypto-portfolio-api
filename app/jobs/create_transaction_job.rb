class CreateTransactionJob < ApplicationJob
  queue_as :default

  def perform(asset_id, quantity, purchase_price_cents, transaction_type = "buy")
    asset = Asset.find(asset_id)

    CreateTransaction.call(asset, quantity, purchase_price_cents, transaction_type)
  end
end
