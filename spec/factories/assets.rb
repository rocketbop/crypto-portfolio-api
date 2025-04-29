FactoryBot.define do
  factory :asset do
    association :asset_type
    association :user

    after(:create) do |asset|
      create(:transaction, asset:, user: asset.user)
    end
  end
end
