module Messages
  class CreateFromTelegram
    def initialize(chat_session:, payload:)
      @chat_session = chat_session
      @payload = payload
    end

    def call
      Message.create!(
        chat_session: chat_session,
        task: chat_session.current_task,
        role: "user",
        source: "telegram",
        body: message_text,
        telegram_message_id: telegram_message_id,
        metadata: message_metadata
      )
    end

    private

    attr_reader :chat_session, :payload

    def telegram_message
      payload.fetch("message")
    end

    def telegram_message_id
      telegram_message["message_id"]
    end

    def message_text
      telegram_message["text"].to_s.strip
    end

    def message_metadata
      {
        update_id: payload["update_id"],
        telegram_chat_id: telegram_message.dig("chat", "id"),
        telegram_user_id: telegram_message.dig("from", "id"),
        chat_type: telegram_message.dig("chat", "type"),
        from_username: telegram_message.dig("from", "username"),
        from_first_name: telegram_message.dig("from", "first_name")
      }
    end
  end
end
