class Api::V1::AssetsController < ApplicationController
  before_action :authenticate_request

  def show
    asset = Asset.find(params[:id])
    render json: asset
  end
end
