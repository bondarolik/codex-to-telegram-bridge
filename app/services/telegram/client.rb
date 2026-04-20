require "net/http"
require "json"

module Telegram
  class Client
    BASE_URL = "https://api.telegram.org".freeze

    def send_message(chat_id:, text:)
      uri = URI("#{BASE_URL}/bot#{token}/sendMessage")

      request = Net::HTTP::Post.new(uri)
      request["Content-Type"] = "application/json"
      request.body = {
        chat_id: chat_id,
        text: text
      }.to_json

      response = Net::HTTP.start(uri.hostname, uri.port, use_ssl: true) do |http|
        http.request(request)
      end

      Rails.logger.info("[Telegram::Client] status=#{response.code} body=#{response.body}")

      parsed = JSON.parse(response.body)

      unless response.is_a?(Net::HTTPSuccess) && parsed["ok"] == true
        raise "Telegram sendMessage failed: #{response.body}"
      end

      parsed
    end

    private

    def token
      ENV["TELEGRAM_BOT_TOKEN"].presence || raise("Missing TELEGRAM_BOT_TOKEN")
    end
  end
end
