class Portfolio
  def initialize(user:)
    user = user
    @assets = user.assets
  end

  def total_quantity
    assets.sum(&:quantity)
  end

  def total_value_cents
    assets.sum do |asset|
      asset.quantity * Prices.for(asset.name).to_f * 100
    end
  end

  private

  attr_reader :user, :assets
end
