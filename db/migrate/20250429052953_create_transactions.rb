class CreateTransactions < ActiveRecord::Migration[7.2]
  def change
    create_table :transactions do |t|
      t.integer "user_id", null: false
      t.integer "asset_id", null: false
      t.decimal "quantity"
      t.integer "purchase_price_cents"
      t.decimal "new_asset_value", precision: 15, scale: 2
      t.decimal "previous_total_value", precision: 15, scale: 2
      t.decimal "new_total_value", precision: 15, scale: 2
      t.decimal "previous_total_quantity", precision: 15, scale: 2
      t.decimal "new_total_quantity", precision: 15, scale: 2
      t.datetime "transaction_at", null: false
      t.string "transaction_type"

      t.timestamps
    end
  end
end
