class Api::V1::AuthController < ActionController::API
    def login
      user = User.find_by(email: params[:email])
  
      if user&.authenticate(params[:password])
        token = JWT.encode(
          { user_id: user.id },
          Rails.application.secret_key_base,
          'HS256'
        )
  
        render json: { token: token }, status: :ok
      else
        render json: { error: 'Email ou senha inválidos' }, status: :unauthorized
      end
    end
  end
  