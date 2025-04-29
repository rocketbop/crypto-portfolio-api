class Api::V1::AssetsController < Api::ApiController
  before_action :authenticate_request
  before_action :set_asset

  def show
    render "update"
  end

  def update
    if HandlesAsset.update(asset: @asset, params: asset_params)
      render "update"
    else
      render json: { errors: @asset.errors.full_messages }, status: :unprocessable_entity
    end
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
    params.require(:asset).permit(:quantity, :price_paid_cents)
  end

  def set_asset
    @asset = Asset.find(params[:id])
  end
end
