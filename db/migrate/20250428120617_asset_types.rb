class AssetTypes < ActiveRecord::Migration[7.2]
  def change
    create_table :asset_types do |t|
      t.string :name
      t.string :symbol

      t.timestamps
    end
  end
end
