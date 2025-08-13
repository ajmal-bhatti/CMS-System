json.extract! instructor_info, :id, :first_name, :last_name, :phone, :address, :department, :batch_number, :user_id, :created_at, :updated_at
json.url instructor_info_url(instructor_info, format: :json)
