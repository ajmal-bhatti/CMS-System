json.extract! student_info, :id, :first_name, :last_name, :phone, :address, :semester, :registration_no, :user_id, :created_at, :updated_at
json.url student_info_url(student_info, format: :json)
