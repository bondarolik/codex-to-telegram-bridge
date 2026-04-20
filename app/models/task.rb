class Task < ApplicationRecord
  belongs_to :project
  belongs_to :chat_session
end
