require "sidekiq"
require "sidekiq-cron"

Sidekiq::Cron::Job.load_from_hash!(
  "refresh_coin_prices" => {
    "class" => "RefreshCoinPricesJob",
    "cron"  => "0 * * * *"
  }
)
