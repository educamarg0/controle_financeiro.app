# app/services/whatsapp/send_message.rb
module Whatsapp
  class SendMessage
    def initialize(phone:, message:)
      @phone = phone
      @message = message
    end

    def call
      response = Faraday.post(url) do |req|
        req.headers["Content-Type"] = "application/json"

        req.body = body.to_json
      end

      JSON.parse(response.body)
    end

    private

    def url
      "#{ENV['WAHA_BASE_URL']}/api/sendText"
    end

    def body
      {
        session: "default",
        chatId: format_phone(@phone),
        text: @message
      }
    end

    def format_phone(phone)
      "#{phone}@c.us"
    end
  end
end
