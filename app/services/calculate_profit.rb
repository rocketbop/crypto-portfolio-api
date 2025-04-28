class CalculateProfit
  def self.call(purchase_price_cents:, market_price:)
    market_price_cents = (market_price.to_f * 100).to_i
    new(purchase_price_cents, market_price_cents).calculate
  end

  def initialize(purchase_price_cents, market_price_cents)
    @purchase_price_cents = purchase_price_cents
    @market_price_cents = market_price_cents
  end

  def calculate = ((market_price_cents - purchase_price_cents) / purchase_price_cents) * 100

  private

  attr_reader :market_price_cents, :purchase_price_cents
end
