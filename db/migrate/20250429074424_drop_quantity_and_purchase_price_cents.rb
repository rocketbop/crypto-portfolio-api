class DropQuantityAndPurchasePriceCents < ActiveRecord::Migration[7.2]
  def change
    remove_columns(:assets, :quantity, :purchase_price_cents)
  end
end
