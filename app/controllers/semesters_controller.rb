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
    authorize @semester
  end

  def create
    @semester = Semester.new(semester_params)
    if (@semester.end_date.month - @semester.start_date.month) > 5 && @semester.end_date.year != @semester.start_date.year  && @semester.end_date.year < @semester.start_date.year 
      flash[:alert] = "The semester duration cannot exceed 6 months."
      return render :new
    else
      if @semester.save
      flash[:success] = "Semester created successfully."
      redirect_to admin_dashboard_path
    else
      render :new
    end
    end
    
    
  end

  def edit
  end

  def update
    if @semester.update(semester_params)
      flash[:success] = "Semester Updated Successfully"
      redirect_to semesters_path
    else
      render :edit
    end
  end

  def destroy
    @semester.destroy
    flash[:success] = "Semester deleted successfully."
    redirect_to semesters_path 
  end

  private

  def set_semester
    @semester = Semester.find(params[:id])
  end

  def semester_params
    params.require(:semester).permit(:title, :start_date, :end_date)
  end
end
