require "test_helper"

class AssignCoursesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get assign_courses_index_url
    assert_response :success
  end

  test "should get new" do
    get assign_courses_new_url
    assert_response :success
  end

  test "should get create" do
    get assign_courses_create_url
    assert_response :success
  end
end
