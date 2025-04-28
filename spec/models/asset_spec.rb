require 'rails_helper'

RSpec.describe Asset, type: :model do
  subject(:asset) { build(:asset) }

  it { is_expected.to be_valid }

  it "belongs to an asset type" do
    expect(asset.asset_type).to be_present
    expect(asset.asset_type).to be_a(AssetType)
  end

  describe '#quantity' do
    it "must be greater than 0" do
      asset.quantity = 0
      expect(asset).not_to be_valid
      expect(asset.errors[:quantity]).to include("must be greater than 0")
    end

    it "should be a number" do
      asset.quantity = nil
      expect(asset).not_to be_valid
      expect(asset.errors[:quantity]).to include("can't be blank")
    end
  end

  describe '#purchase_price_cents' do
    it "should be a number" do
      asset.purchase_price_cents = nil
      expect(asset).not_to be_valid
      expect(asset.errors[:purchase_price_cents]).to include("can't be blank")
    end
  end
end
