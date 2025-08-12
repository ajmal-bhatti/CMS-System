class Users::RegistrationsController < Devise::RegistrationsController
  skip_before_action :require_no_authentication, only: [ :new, :create ], if: :admin_signed_in?

  def admin_signed_in?
    user_signed_in? && current_user.admin?
  end

  # Override new action to build resource properly
  def new
    build_resource({})
    respond_with resource
  end

  # Override create action to avoid signing in newly created user if admin is creating
  def create
    build_resource(sign_up_params)

    resource.save
    yield resource if block_given?

    if resource.persisted?
      if admin_signed_in?
        # Admin creates user - do NOT sign in the new user
        flash[:notice] = "User created successfully."
        redirect_to new_student_info_path(user_id: resource.id) # redirect to student info form for the new user
      else
        # Normal signup flow for non-admins
        if resource.active_for_authentication?
          set_flash_message! :notice, :signed_up
          sign_up(resource_name, resource)
          respond_with resource, location: after_sign_up_path_for(resource)
        else
          set_flash_message! :notice, :"signed_up_but_#{resource.inactive_message}"
          expire_data_after_sign_in!
          respond_with resource, location: after_inactive_sign_up_path_for(resource)
        end
      end
    else
      clean_up_passwords resource
      set_minimum_password_length
      respond_with resource
    end
  end

  def after_sign_up_path_for(resource)
    if resource.student?
      # This path is used if a normal student signs up (not admin-created)
      new_student_info_path(user_id: resource.id)
    else
      root_path
    end
  end
end
