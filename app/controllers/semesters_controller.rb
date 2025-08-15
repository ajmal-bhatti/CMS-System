class SemestersController < ApplicationController
  layout "admin"
  before_action :set_semester, only: [ :show, :edit, :update, :destroy ]

  def index
    @semesters = Semester.all
  end

  def show
  end

  def new
    @semester = Semester.new
  end

  def create
    @semester = Semester.new(semester_params)
    if @semester.save
      flash[:notice] = "Semester created successfully."
      redirect_to admin_dashboard_path
    else
      render :new
    end
  end

  def edit
  end

  def update
    if @semester.update(semester_params)
      redirect_to semesters_path, notice: "Semester updated successfully."
    else
      render :edit
    end
  end

  def destroy
    @semester.destroy
    redirect_to semesters_path, notice: "Semester deleted successfully."
  end

  private

  def set_semester
    @semester = Semester.find(params[:id])
  end

  def semester_params
    params.require(:semester).permit(:title, :start_date, :end_date)
  end
end
