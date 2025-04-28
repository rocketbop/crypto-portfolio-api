require 'rails_helper'

RSpec.describe "Api::V1::Assets", type: :request do
  let(:asset_type) { create(:asset_type) }
  let!(:asset) { create(:asset, asset_type: asset_type) }

  describe "GET /show" do
    it "returns the asset" do
      get api_v1_asset_path(asset)

      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)['id']).to eq(asset.id)
    end
  end
end
