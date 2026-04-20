class Message < ApplicationRecord
  belongs_to :chat_session
  belongs_to :task
end
