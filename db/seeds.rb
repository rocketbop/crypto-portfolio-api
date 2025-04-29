
user = User.create!(
  email: 'exampleuser@example.com',
  password: 'password123',
  password_confirmation: 'password123'
)

asset_types = [ { name: "Bitcoin", symbol: "BTC" }, { name: "Ethereum", symbol: "ETH" } ].map do |hash|
  AssetType.create(name: hash[:name], symbol: hash[:symbol])
end

asset_types.each do |asset_type|
  asset = Asset.create!(user:, asset_type:)
  CreateTransaction.call(asset, 1.5, 10_00, "buy")
  CreateTransaction.call(asset, 1.0, 100_00, "buy")
  CreateTransaction.call(asset, 0.1, 200_00, "buy")
  CreateTransaction.call(asset, 0.5, 50_00, "buy")
end
