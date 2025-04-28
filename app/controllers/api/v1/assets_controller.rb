class Api::V1::AssetsController < ApplicationController
  before_action :authenticate_request
  before_action :set_asset

  def show
    render json: @asset
  end

  def update
    if @asset.update(asset_params)
      render json: @asset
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
