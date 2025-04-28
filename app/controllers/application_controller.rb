class ApplicationController < ActionController::Base
  allow_browser versions: :modern

  def authenticate_request
    token = request.headers["Authorization"]&.split(" ")&.last

    if token
      begin
        decoded_token = JWT.decode(token, Rails.application.secret_key_base).first
        @current_user = User.find_by(id: decoded_token["user_id"])
      rescue
        @current_user = nil
      end
    end

    render json: { error: "Not Authorized" }, status: :unauthorized unless @current_user
  end
end
