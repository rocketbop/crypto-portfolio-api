class HandlesAsset
  def self.update(asset:, quantity:, purchase_price_cents:, transaction_type: "buy")
    ActiveRecord::Base.transaction do
      previous_total_value = Portfolio.new(user: asset.user).total_value_cents
      previous_total_quantity = Portfolio.new(user: asset.user).total_quantity

      transaction = asset.transactions.create!(
        user_id: asset.user_id,
        transaction_at: Time.current,
        previous_total_value: previous_total_value,
        previous_total_quantity:,
        transaction_type: transaction_type,
        quantity: quantity,
        purchase_price_cents: purchase_price_cents
      )

      new_total_value = Portfolio.new(user: asset.user).total_value_cents
      new_total_quantity = Portfolio.new(user: asset.user).total_quantity
      transaction.update!(new_total_value:, new_total_quantity:)
    end
  end
end
