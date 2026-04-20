module Messages
  class CreateAssistant
    def initialize(chat_session:, text:)
      @chat_session = chat_session
      @text = text
    end

    def call
      Message.create!(
        chat_session: chat_session,
        task: chat_session.current_task,
        role: "assistant",
        source: "rails",
        body: text
      )
    end

    private

    attr_reader :chat_session, :text
  end
end
