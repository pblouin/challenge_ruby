class Task < ApplicationRecord
	belongs_to :project

  EXPIRATION_PERIOD = 6.months

	enum :status, { active: 0, expired: 1 }

	scope :active, -> { where(status: :active) }

	validates :name, presence: true

	# Inline editing & deleting a task in the UI & if task get expired
	# Live update via turbo and websocket
	after_update_commit :broadcast_removal_or_replacement
  after_destroy_commit -> { broadcast_remove_to "tasks" }

  # Set an expiration date 6 months after the creation
  before_create :set_expiration_date

	# Not implemented : 
	# Task can relate to other tasks
	belongs_to :parent, class_name: "Task", optional: true
	has_many :tasks, class_name: "Task", foreign_key: "parent_id"

	private

  def set_expiration_date
    self.expires_at ||= created_at + EXPIRATION_PERIOD
  end

  def broadcast_removal_or_replacement
    if expired?
      broadcast_remove_to "tasks"
    else
      broadcast_replace_to "tasks", partial: "tasks/task", locals: { project: project, task: self }
    end
  end

  # Not implemented : 
	# Recursive method to get all descendant tasks
  def all_descendant_tasks
    tasks + tasks.flat_map(&:all_descendant_tasks)
  end
end
