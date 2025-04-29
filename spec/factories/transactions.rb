FactoryBot.define do
  factory :transaction do
    quantity { 1.1 }
    purchase_price_cents { 200 }
    transaction_at { Time.current }

    association :user
  end
end
