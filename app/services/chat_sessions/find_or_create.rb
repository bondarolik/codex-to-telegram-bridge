module ChatSessions
  class FindOrCreate
    def initialize(telegram_chat_id:, telegram_user_id:)
      @telegram_chat_id = telegram_chat_id
      @telegram_user_id = telegram_user_id
    end

    def call
      chat_session = ChatSession.find_or_initialize_by(
        telegram_chat_id: telegram_chat_id,
        telegram_user_id: telegram_user_id
      )

      if chat_session.new_record?
        chat_session.status = "active"
        chat_session.last_message_at = Time.current
        chat_session.save!
      else
        chat_session.update!(last_message_at: Time.current)
      end

      chat_session
    end

    private

    attr_reader :telegram_chat_id, :telegram_user_id
  end
end
