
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
  HandlesAsset.update(asset:, quantity: rand(1.5..5.5), purchase_price_cents: rand(100..500))
  HandlesAsset.update(asset:, quantity: rand(1.5..5.5), purchase_price_cents: rand(100..500))
  HandlesAsset.update(asset:, quantity: rand(1.5..5.5), purchase_price_cents: rand(100..500))
  HandlesAsset.update(asset:, quantity: rand(1.5..5.5), purchase_price_cents: rand(100..500))
end
