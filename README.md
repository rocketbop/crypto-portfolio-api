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
