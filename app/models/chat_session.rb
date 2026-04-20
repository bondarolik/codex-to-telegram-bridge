class ChatSession < ApplicationRecord
  belongs_to :project
  belongs_to :current_task, class_name: "Task", optional: true
end
