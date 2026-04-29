module Tasks
  class AssignCurrent
    def initialize(chat_session:, task:)
      @chat_session = chat_session
      @task = task
    end

    def call
      raise ArgumentError, "Task does not belong to current project" if invalid_project_scope?

      chat_session.update!(current_task: task)
      task
    end

    private

    attr_reader :chat_session, :task

    def invalid_project_scope?
      chat_session.project.blank? || task.project_id != chat_session.project_id
    end
  end
end
