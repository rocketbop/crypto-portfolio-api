require "rails_helper"

RSpec.describe Portfolio do
  let!(:user) { create(:user) }
  let(:bitcoin) { create(:asset_type) }
  let(:ethereum) { create(:asset_type, :ethereum) }
  let(:asset1) { create(:asset, :without_transaction, user:, asset_type: bitcoin) }
  let(:asset2) { create(:asset, :without_transaction, user:, asset_type: ethereum) }

  before do
      allow(Prices).to receive(:for).with("Bitcoin").and_return("30000.00")
      allow(Prices).to receive(:for).with("Ethereum").and_return("2000.00")
    create(:transaction, asset: asset1, quantity: 2)
    create(:transaction, asset: asset2, quantity: 3.5)
  end

  describe "#total_quantity" do
    it "returns the total quantity based on transactions" do
      portfolio = described_class.new(assets: [ asset1, asset2 ])
      expect(portfolio.total_quantity).to eq(5.5)
    end
  end

  describe "#total_value_cents" do
    it "returns the total value in cents using transaction quantities and asset type names" do
      portfolio = described_class.new(assets: [ asset1, asset2 ])

      expect(portfolio.total_value_cents).to eq(6_700_000.0)
    end
  end
end
