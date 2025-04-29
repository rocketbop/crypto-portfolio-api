require "rails_helper"

RSpec.describe CalculateProfit do
  describe ".call" do
    subject(:call) { described_class.call(purchase_price_cents:, market_value:) }

    context "when market value is higher than purchase price" do
      let(:purchase_price_cents) { 10_000 }
      let(:market_value) { 150.00 }

      it "returns positive profit percentage" do
        expect(call).to eq(50.0)
      end
    end

    context "when market value is lower than purchase price" do
      let(:purchase_price_cents) { 20_000 }
      let(:market_value) { 150.00 }

      it "returns negative profit percentage" do
        expect(call).to eq(-25.0)
      end
    end

    context "when market value equals purchase price" do
      let(:purchase_price_cents) { 10_000 }
      let(:market_value) { 100.00 }

      it "returns zero profit" do
        expect(call).to eq(0.0)
      end
    end

    context "with float precision edge cases" do
      let(:purchase_price_cents) { 3_333 }
      let(:market_value) { 35.00 }

      it "returns a rounded result" do
        expect(call).to be_within(0.01).of(5.01)
      end
    end
  end
end
