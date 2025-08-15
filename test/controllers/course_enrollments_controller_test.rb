require "test_helper"

class CourseEnrollmentsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get course_enrollments_index_url
    assert_response :success
  end

  test "should get new" do
    get course_enrollments_new_url
    assert_response :success
  end

  test "should get create" do
    get course_enrollments_create_url
    assert_response :success
  end

  test "should get show" do
    get course_enrollments_show_url
    assert_response :success
  end

  test "should get edit" do
    get course_enrollments_edit_url
    assert_response :success
  end

  test "should get update" do
    get course_enrollments_update_url
    assert_response :success
  end

  test "should get destroy" do
    get course_enrollments_destroy_url
    assert_response :success
  end
end
