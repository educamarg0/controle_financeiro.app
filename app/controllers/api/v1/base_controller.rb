module Api
  module V1
    class BaseController < ActionController::API
      before_action :authenticate_request

      private

      def authenticate_request
        header = request.headers['Authorization']
        token = header.split(' ').last if header

        if token.nil?
          return render json: { error: 'Token ausente' }, status: :unauthorized
        end

        begin
          decoded = JWT.decode(
            token,
            Rails.application.secret_key_base,
            true,
            algorithm: 'HS256'
          )

          @current_user = User.find(decoded[0]['user_id'])

        rescue JWT::DecodeError, ActiveRecord::RecordNotFound
          render json: { error: 'Token inválido' }, status: :unauthorized
        end
      end

      def current_user
        @current_user
      end
    end
  end
end
