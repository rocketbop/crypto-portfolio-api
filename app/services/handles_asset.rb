class HandlesAsset
  def self.update(asset:, quantity:, purchase_price_cents:, transaction_type: "buy")
    ActiveRecord::Base.transaction do
      assets = asset.user.assets
      portfolio = Portfolio.new(assets:)
      previous_total_value = portfolio.total_value_cents
      previous_total_quantity = portfolio.total_quantity

      transaction = asset.transactions.create!(
        user_id: asset.user_id,
        transaction_at: Time.current,
        previous_total_value: previous_total_value,
        previous_total_quantity:,
        transaction_type: transaction_type,
        quantity: quantity,
        purchase_price_cents: purchase_price_cents,
        market_price: (Prices.for(asset.name).to_f * 100)
      )

      assets = assets.reject { |a| a.id == asset.id } + [ asset ]

      portfolio = Portfolio.new(assets:)
      new_total_value = portfolio.total_value_cents
      new_total_quantity = portfolio.total_quantity
      new_asset_value = asset.market_value

      profit_loss = CalculateProfit.call(purchase_price_cents:, market_value: asset.market_value)

      transaction.update!(new_total_value:, new_total_quantity:, profit_loss:, new_asset_value:)
    end
  end
end
