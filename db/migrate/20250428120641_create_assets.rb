class CreateAssets < ActiveRecord::Migration[7.2]
  def change
    create_table :assets do |t|
      t.decimal :quantity
      t.integer :purchase_price_cents
      t.references :asset_type, null: false, foreign_key: true

      t.timestamps
    end
  end
end
