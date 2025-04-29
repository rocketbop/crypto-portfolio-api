FactoryBot.define do
  factory :asset_type do
    name { "Bitcoin" }
    symbol { "BTC" }

    trait :ethereum do
      name { "Ethereum" }
      symbol { "ETH" }
    end
  end
end
