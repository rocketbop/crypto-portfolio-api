require 'rails_helper'

RSpec.describe "Api::V1::Assets", type: :request do
  let(:asset_type) { create(:asset_type) }
  let(:user) { create(:user) }
  let!(:asset) { create(:asset, user:, asset_type:) }
  let!(:ethereum) { create(:asset_type, :ethereum) }

  let(:headers) { { 'Authorization' => "Bearer #{sign_in(user)}" } }

  describe "GET /show" do
    it "returns the asset" do
      get api_v1_asset_path(asset), headers: headers

      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)['id']).to eq(asset.id)
    end

    context "when the user authorization headers are not valid" do
      let(:headers) { { 'Authorization' => "Bearer SOMEBADTOKEN}" } }

      it "returns unauthorized" do
        get api_v1_asset_path(asset), headers: headers

        expect(response).to have_http_status(:unauthorized)
      end
    end
  end

  describe "POST /create" do
    subject(:post_request) do
      post api_v1_assets_path, params: params, headers: headers
    end

    let(:params) { { asset: { quantity: 1, purchase_price_cents: 500_000, asset_type: "ETH" } } }

    it "creates an asset" do
      expect { post_request }.to change { user.assets.count }.from(1).to(2)
      expect(response).to have_http_status(:ok)
    end

    it "records the transaction" do
      post_request

      new_asset = Asset.find_by(asset_type: ethereum)
      expect(new_asset.transactions.first).to have_attributes(
        quantity: 1,
        purchase_price_cents: 500_000
      )
    end
  end

  describe "PATCH /update" do
    subject(:update_request) do
      patch api_v1_asset_path(asset), params: { asset: { quantity: 99, purchase_price_cents: 300_000 } }, headers: headers
    end
    it "updates the asset" do
      expect { update_request }.to change { asset.transactions.count }.by(1)

      expect(response).to have_http_status(:ok)
    end
  end

  describe "DELETE /destroy" do
    it "deletes the asset" do
      delete api_v1_asset_path(asset), headers: headers

      expect(response).to have_http_status(:no_content)
      expect(Asset.find_by(id: asset.id)).to eq(nil)
    end
  end
end
