class Users::RegistrationsController < Devise::RegistrationsController
  skip_before_action :require_no_authentication, only: [ :new, :create ], if: :admin_signed_in?
  layout "admin"
  # Allow admin to stay signed in while creating users
  def admin_signed_in?
    user_signed_in? && current_user.admin?
  end

  def new
    build_resource({})
    respond_with resource
  end

  def create
    build_resource(sign_up_params)

    if resource.save
      yield resource if block_given?

      if admin_signed_in?
        flash[:notice] = "User created successfully."

        if resource.student?
          redirect_to new_student_info_path(user_id: resource.id)
        elsif resource.instructor?
          redirect_to new_instructor_info_path(user_id: resource.id)
        else
          redirect_to admin_dashboard_path
        end

      else
        # Normal signup flow
        if resource.active_for_authentication?
          set_flash_message! :notice, :signed_up
          sign_up(resource_name, resource)
          redirect_to after_sign_up_path_for(resource)
        else
          set_flash_message! :notice, :"signed_up_but_#{resource.inactive_message}"
          expire_data_after_sign_in!
          redirect_to after_inactive_sign_up_path_for(resource)
        end
      end
    else
      clean_up_passwords resource
      set_minimum_password_length
      respond_with resource
    end
  end

  protected

  # Role-based redirection after normal sign up
  def after_sign_up_path_for(resource)
    if resource.student?
      new_student_info_path(user_id: resource.id)
    elsif resource.instructor?
      new_instructor_info_path(user_id: resource.id)
    elsif resource.admin?
      admin_dashboard_path
    else
      root_path
    end
  end

  # Permit role parameter
  def sign_up_params
    params.require(:user).permit(:email, :password, :password_confirmation, :role)
  end
end
