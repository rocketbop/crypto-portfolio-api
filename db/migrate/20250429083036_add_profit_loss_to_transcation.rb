class AddProfitLossToTranscation < ActiveRecord::Migration[7.2]
  def change
    add_column :transactions, :profit_loss, :decimal, precision: 6, scale: 2, null: true
  end
end
