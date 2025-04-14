# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# Seed at least 100 projects, each with 25+ tasks
# Include a mix of expired and non-expired tasks

Project.destroy_all
Task.destroy_all

100.times do
	project = Project.create(name: Faker::Company.bs.capitalize)

	rand(25).times do 
		task = Task.create(project: project, name: Faker::Hacker.verb, status: rand(2))
	end
end
