class TasksController < ApplicationController
	before_action :set_project
	before_action :set_task, only: [ :edit, :update, :show, :destroy ]

  def index
    @tasks = @project.tasks

    render partial: "tasks/tasks_list", locals: { project: @project, tasks: @tasks }
  end

  def show
  	render partial: "tasks/task", locals: { project: @project, task: @task }
  end

  def edit
    render partial: "tasks/form", locals: { project: @project, task: @task }
  end

  def update
	  if @task.update(task_params)
	    render partial: "tasks/task", locals: { project: @project, task: @task }
	  else
	    render partial: "tasks/form", locals: { project: @project, task: @task }
	  end
	end

	def destroy
		@task.destroy

	  respond_to do |format|
	    format.turbo_stream { render turbo_stream: turbo_stream.remove(@task) }
	    format.html { redirect_to project_tasks_path(@project), notice: "Task was deleted." }
	  end
	end

	private

	def set_project
		@project = Project.find(params[:project_id])
	end

	def set_task
		@task = Task.find(params[:id])
	end

	def task_params
  	params.require(:task).permit(:name)
	end
end
