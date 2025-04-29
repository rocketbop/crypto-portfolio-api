class PortfoliosController < ApplicationController
  before_action :authenticate_user!

  def show
    @assets = current_user.assets
    @portfolio = Portfolio.new(user: @current_user)
  end
end
