module Tasks
  class Create
    def initialize(chat_session:, title:)
      @chat_session = chat_session
      @title = title.to_s.strip
    end

    def call
      raise ArgumentError, "Project must be selected first" if chat_session.project.blank?
      raise ArgumentError, "Task title cannot be blank" if title.blank?

      task = Task.create!(
        project: chat_session.project,
        chat_session: chat_session,
        title: title,
        status: "active"
      )

      chat_session.update!(current_task: task)

      task
    end

    private

    attr_reader :chat_session, :title
  end
end
