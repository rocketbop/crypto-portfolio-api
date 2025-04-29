class AddMarketPriceToTransaction < ActiveRecord::Migration[7.2]
  def change
    add_column :transactions, :market_price, :decimal, precision: 6, scale: 2, null: true
  end
end
