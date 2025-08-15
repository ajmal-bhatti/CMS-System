require "test_helper"

class TemplateControllerTest < ActionDispatch::IntegrationTest
  test "should get defaults" do
    get template_defaults_url
    assert_response :success
  end
end
