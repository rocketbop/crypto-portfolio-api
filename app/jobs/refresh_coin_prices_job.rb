class RefreshCoinPricesJob < ApplicationJob
  queue_as :default

  def perform
    Prices.coin_prices
  end
end
