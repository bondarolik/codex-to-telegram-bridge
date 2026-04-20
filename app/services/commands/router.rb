module Commands
  class Router
    def initialize(chat_session:, message:)
      @chat_session = chat_session
      @message = message
    end

    def call
      text = message.body

      case
      when text.start_with?("/project")
        handle_project
      when text == "/context"
        handle_context
      else
        default_response
      end
    end

    private

    attr_reader :chat_session, :message

    def handle_project
      slug = message.body.split(" ")[1]

      return "Please provide project slug: /project wineclub" if slug.blank?

      project = Project.find_by(slug: slug)

      return "Project not found: #{slug}" unless project

      chat_session.update!(project: project)

      "Project set to #{project.name}"
    end

    def handle_context
      project = chat_session.project
      task = chat_session.current_task

      <<~TEXT
        Context:
        Project: #{project&.name || "not set"}
        Task: #{task&.title || "not set"}
      TEXT
    end

    def default_response
      "Unknown command"
    end
  end
end
