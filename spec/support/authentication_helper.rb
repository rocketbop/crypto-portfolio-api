module AuthenticationHelper
  def sign_in(user)
    post '/api/v1/sessions', params: { email: user.email, password: user.password }
    JSON.parse(response.body)['token']
  end
end
