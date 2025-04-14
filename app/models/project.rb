class Project < ApplicationRecord
  has_many :tasks, dependent: :destroy
  
  validates :name, presence: true

  after_destroy_commit -> { broadcast_remove_to "projects" }
end
