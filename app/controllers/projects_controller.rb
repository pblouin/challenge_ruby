class ProjectsController < ApplicationController
	def index
		@projects = Project.includes(:tasks)
											 .where(tasks: { status: Task.statuses[:active] })
											 .order(name: :asc)
	end

	def destroy
		@project = Project.find(params[:id])
		@project.destroy

	  respond_to do |format|
	    format.turbo_stream { render turbo_stream: turbo_stream.remove(@project) }
	    format.html { redirect_to project_path(@project), notice: "Project was deleted." }
	  end
	end
end
