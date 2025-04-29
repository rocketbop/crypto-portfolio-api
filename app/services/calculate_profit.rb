class CalculateProfit
  def self.call(purchase_price_cents:, market_value:)
    market_value_cents = (market_value.to_f * 100)
    purchase_price_cents = purchase_price_cents.to_f

    new(purchase_price_cents, market_value_cents).calculate
  end

  def initialize(purchase_price_cents, market_value_cents)
    @purchase_price_cents = purchase_price_cents
    @market_value_cents = market_value_cents
  end

  def calculate
    ((market_value_cents - purchase_price_cents) / purchase_price_cents) * 100
  end

  private

  attr_reader :market_value_cents, :purchase_price_cents
end
