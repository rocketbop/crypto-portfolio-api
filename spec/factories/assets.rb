FactoryBot.define do
  factory :asset do
    quantity { 1.1 }
    purchase_price_cents { 200 }

    association :asset_type
    association :user
  end
end
