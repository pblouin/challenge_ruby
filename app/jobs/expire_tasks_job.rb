class ExpireTasksJob < ApplicationJob
  queue_as :default

  def perform
    Task.active.where('expires_at <= ?', Time.current).find_each do |task|
      task.update(status: :expired)
    end
  end
end
