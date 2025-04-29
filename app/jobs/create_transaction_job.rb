class CreateTransactionJob < ApplicationJob
  queue_as :default

  def perform(asset_id, quantity, purchase_price_cents, transaction_type = "buy")
    asset = Asset.find(asset_id)

    HandlesAsset.update(
      asset: asset,
      quantity: quantity,
      purchase_price_cents: purchase_price_cents,
      transaction_type: transaction_type
    )
  end
end
