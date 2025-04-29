require 'rails_helper'

RSpec.describe Asset, type: :model do
  subject(:asset) { build(:asset) }

  it { is_expected.to be_valid }

  it "belongs to an asset type" do
    expect(asset.asset_type).to be_present
    expect(asset.asset_type).to be_a(AssetType)
  end
end
