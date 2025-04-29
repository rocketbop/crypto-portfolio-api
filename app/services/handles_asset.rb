class HandlesAsset
  def self.update(asset:, quantity:, purchase_price_cents:, transaction_type: "buy")
    asset.transactions.create!(
      user_id: asset.user_id,
      transaction_at: Time.current,
      transaction_type:,
      quantity:,
      purchase_price_cents:
    )
  end
end
