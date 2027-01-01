module AuthenticationHelper
  def api_token
    Rails.application.credentials.dig(:api, :token)
  end
end
