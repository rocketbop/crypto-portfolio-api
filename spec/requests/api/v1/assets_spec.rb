require 'rails_helper'

RSpec.describe "Api::V1::Assets", type: :request do
  let(:asset_type) { create(:asset_type) }
  let(:user) { create(:user) }
  let!(:asset) { create(:asset, user:, asset_type:) }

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
end
