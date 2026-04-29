module Commands
  class Router
    def initialize(chat_session:, message:)
      @chat_session = chat_session
      @message = message
    end

    def call
      text = message.body.to_s.strip

      case
      when text.start_with?("/project")
        handle_project
      when text.start_with?("/task new")
        handle_task_new
      when text.start_with?("/task use")
        handle_task_use
      when text == "/context"
        handle_context
      else
        default_response
      end
    rescue ArgumentError => e
      e.message
    end

    private

    attr_reader :chat_session, :message

    def handle_project
      slug = message.body.split(" ")[1]

      return "Please provide project slug: /project wineclub" if slug.blank?

      project = Project.find_by(slug: slug)
      return "Project not found: #{slug}" unless project

      chat_session.update!(project: project, current_task: nil)

      "Project set to #{project.name}"
    end

    def handle_task_new
      title = message.body.delete_prefix("/task new").strip
      return "Please provide task title: /task new Build webhook" if title.blank?

      task = Tasks::Create.new(
        chat_session: chat_session,
        title: title
      ).call

      "Task created and selected: ##{task.id} #{task.title}"
    end

    def handle_task_use
      identifier = message.body.delete_prefix("/task use").strip
      return "Please provide task id: /task use 12" if identifier.blank?
      return "Project must be selected first" if chat_session.project.blank?

      task = chat_session.project.tasks.find_by(id: identifier)
      return "Task not found in current project: #{identifier}" unless task

      Tasks::AssignCurrent.new(
        chat_session: chat_session,
        task: task
      ).call

      "Task selected: ##{task.id} #{task.title}"
    end

    def handle_context
      project = chat_session.project
      task = chat_session.current_task

      task_summary =
        if task&.working_summary.present?
          task.working_summary
        else
          "not set"
        end

      <<~TEXT
        Context:
        Project: #{project&.name || "not set"}
        Task: #{task ? "##{task.id} #{task.title}" : "not set"}
        Task summary: #{task_summary}
      TEXT
    end

    def default_response
      <<~TEXT
        Unknown command

        Available commands:
        /project PROJECT_SLUG
        /task new TASK_TITLE
        /task use TASK_ID
        /context
      TEXT
    end
  end
end
