# README

In order to get up and running:

- run `bundle`
- run `bundle exec rails db:reset`
- run `bundle exec rails s`

You can run the test suite with `bundle exec rspec`

The DB should be seeded with the seeds automatically, and you can login with the default user as found in `seeds.rb`

The default view will be the portfolio view, which fetches the live prices from Gecko, unless they have been cached recently, and shows a basic view for the portfolio including each asset's profit or loss, hopefully profit.

When updating via the API, a call must be made to the api session endpoint to get a token, and this must be included as the bearer tokens when making requests to the assets API endpoint.

## Example getting a token and making a request to the Assets API

```
    post '/api/v1/sessions', params: { email: user.email, password: user.password } # returns the token
    patch 'api/v1/assets/<asset_id>', params: { asset: { quantity: 99 } }, headers:  { 'Authorization' => <The bearer token> }
```

## Assumptions about the projects

The requirements had some ambiguity. For example in section 2 it requested that you could the asset should store the quantity total, but also each unit's price. I took it to mean we should record each transaction, but then that means that an update to the asset should not send the overall quality - which is what the requirmemnt might read as - but instead the new purchase. And they should be totted up generally on the backend.

It also said you can create or update, but I think this systtem would actually be just update, or create and destroy, because we don't wanto to change transactions, we just want to reverse them if necessary but generall just make sales/purchases.

So i used the asset as a hlder for a coin/account. And did not allow it to keep data in it's table about quantity.

The transactions act as the timeline of changes of quantity, value, and price paid over time.

Another issue I found hard to reconcile - the requirment seem to suggest this is for the user to log their purchse price and the quantity, as if they know these values. But this might not match the real market values from the API. If they bought one bitcoin for 50 dollars, well this will mess up the values when we really calculate the market value from the API. I suppose the compromise maybe is to take just the coin quantity as the input, and then work it out from there.
