module Telegram
  class UpdateProcessor
    def initialize(payload:)
      @payload = payload
    end

    def call
      return unless processable_message?

      chat_session = ChatSessions::FindOrCreate.new(
        telegram_chat_id: telegram_id,
        telegram_user_id: telegram_user_id
      ).call

      Messages::CreateFromTelegram.new(
        chat_session: chat_session,
        payload: payload
      ).call
    end

    private

    attr_reader :payload

    def processable_message?
      payload["message"].present? && message_text.present?
    end

    def message
      payload["message"]
    end

    def message_text
      message["text"].to_s.strip
    end

    def telegram_id
      message.dig("chat", "id")
    end

    def telegram_user_id
      message.dig("from", "id")
    end
  end
end
