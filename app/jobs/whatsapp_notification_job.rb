class WhatsappNotificationJob < ApplicationJob
  queue_as :default

  def perform(user_id, message)
    user = User.find(user_id)

    Rails.logger.info "📲 Enviando WhatsApp para #{user.email}"
    Rails.logger.info "Mensagem: #{message}"

    
  end
end
