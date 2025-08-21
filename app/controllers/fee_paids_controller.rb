class FeePaidsController < ApplicationController
  layout "admin"

  before_action :set_fee_paid, only: [ :show, :edit, :update, :destroy ]

  # List all fee payments
  #

  def index
    @fee_paids = FeePaid.all
  end

  # Show individual fee payment
  def show
  end

  def edit
  end
  def update
  end
  # Form to add a new fee payment
  def new
    @fee_paid = FeePaid.new
    @semesters = Semester.all
   authorize @fee_paid
  end

  def destroy
  end
  # Search for student by registration number
  def search_student
  @semesters = Semester.all
  registration_number = params[:registration_number]

  @student = StudentInfo.find_by(registration_no: registration_number)

  if @student
    # Check if fee already paid for the selected semester
    semester_id = params.dig(:fee_paid, :semester_id)
    @fee_paid_exists = FeePaid.exists?(registration_number: @student.registration_no, semester_id: semester_id)

    # Only create a new FeePaid instance if not paid yet
    @fee_paid = @fee_paid_exists ? nil : FeePaid.new(semester_id: semester_id)
  else
    flash[:alert] = "Student not found."
  end

  render :new
end


  # Create fee payment record
  def create
    @fee_paid = FeePaid.new(fee_paid_params)

    # Check duplicate
    if FeePaid.exists?(semester_id: @fee_paid.semester_id, registration_number: @fee_paid.registration_number)
      flash[:alert] = "This student has already paid for the selected semester."
      redirect_to new_fee_paid_path and return
    end

    if @fee_paid.save
      flash[:success] = "Fee payment recorded successfully."
      redirect_to admin_dashboard_path
    else
      @semesters = Semester.all
      flash.now[:alert] = "Please select a semester."
      render :new, status: :unprocessable_entity
    end
  end

  private

  # Strong params
  def fee_paid_params
    params.require(:fee_paid).permit(:semester_id, :registration_number)
  end

  # Callback for show/edit/update/destroy
  def set_fee_paid
    @fee_paid = FeePaid.find(params[:id])
  end
end
