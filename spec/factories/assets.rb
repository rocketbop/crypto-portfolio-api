FactoryBot.define do
  factory :asset do
    association :asset_type
    association :user

    transient do
      skip_transaction { false }
    end

    trait :without_transaction do
      skip_transaction { true }
    end

    after(:create) do |asset, evaluator|
      create(:transaction, asset:, user: asset.user) unless evaluator.skip_transaction
    end
  end
end
