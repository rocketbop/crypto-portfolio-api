class Api::V1::AssetsController < ApplicationController
  def show
    asset = Asset.find(params[:id])
    render json: asset
  end
end
