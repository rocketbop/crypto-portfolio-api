class Portfolio
  def initialize(assets:)
    @assets = assets
  end

  def total_quantity
    assets.sum(&:quantity)
  end

  def total_value
    assets.sum(&:market_value)
  end

  private

  attr_reader :user, :assets
end
