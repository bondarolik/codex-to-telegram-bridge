class CodexRun < ApplicationRecord
  belongs_to :chat_session
  belongs_to :task
  belongs_to :project
  belongs_to :message
end
