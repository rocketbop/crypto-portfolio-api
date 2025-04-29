FactoryBot.define do
  factory :asset do
    association :asset_type
    association :user
  end
end
