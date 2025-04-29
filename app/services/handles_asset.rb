class HandlesAsset
  def self.update(asset:, quantity:, purchase_price_cents:, transaction_type: "buy")
    CreateTransactionJob.perform_later(asset.id, quantity, purchase_price_cents, transaction_type)
  end
end
