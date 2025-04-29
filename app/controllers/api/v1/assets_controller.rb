class Api::V1::AssetsController < Api::ApiController
  before_action :authenticate_request
  before_action :set_asset, only: [ :show, :update, :destroy ]

  def show
    render "update"
  end

  def create
    quantity = asset_params[:quantity]
    purchase_price_cents = asset_params[:purchase_price_cents]
    symbol = asset_params[:asset_type]

    asset_type = AssetType.find_by!(symbol:)
    @asset = asset_type.assets.create!(user: current_user)

    HandlesAsset.update(asset: @asset, quantity:, purchase_price_cents:)
    render "create"
  end
  def update
    quantity = asset_params[:quantity]
    purchase_price_cents = asset_params[:purchase_price_cents]
    transaction_type = asset_params[:transaction_type]

    HandlesAsset.update(asset: @asset, quantity:, purchase_price_cents:, transaction_type:)
    @asset.save
    render "update"
  end

  def destroy
    if @asset.destroy
      head :no_content
    else
      render json: { error: @asset.errors.full_message }, status: :unprocessable_entity
    end
  end

  private

  def asset_params
    params.require(:asset).permit(:quantity, :purchase_price_cents, :asset_type, :transcation_type)
  end

  def set_asset
    @asset = Asset.find(params[:id])
  end
end
