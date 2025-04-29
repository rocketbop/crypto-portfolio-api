class Prices
  GECKO_URL="https://api.coingecko.com/api/v3/simple/price?ids=bitcoin,ethereum,litecoin&vs_currencies=usd".freeze

  # @return [String|nil]
  def self.for(name)
    coin_prices.dig(name.downcase, "usd")
  end

  def self.coin_prices
    Rails.cache.fetch("coin_prices", expires_in: 60.minutes) do
      response = RestClient.get(GECKO_URL)
      JSON.parse(response.body)
    rescue StandardError
      { "bitcoin" => { "usd" => "50.00" }, "ethereum" => { "usd" => "50.00" } }
    end
  end
end
