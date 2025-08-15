require "test_helper"

class FeePaidsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @fee_paid = fee_paids(:one)
  end

  test "should get index" do
    get fee_paids_url
    assert_response :success
  end

  test "should get new" do
    get new_fee_paid_url
    assert_response :success
  end

  test "should create fee_paid" do
    assert_difference("FeePaid.count") do
      post fee_paids_url, params: { fee_paid: { registration_number: @fee_paid.registration_number, semester_id: @fee_paid.semester_id } }
    end

    assert_redirected_to fee_paid_url(FeePaid.last)
  end

  test "should show fee_paid" do
    get fee_paid_url(@fee_paid)
    assert_response :success
  end

  test "should get edit" do
    get edit_fee_paid_url(@fee_paid)
    assert_response :success
  end

  test "should update fee_paid" do
    patch fee_paid_url(@fee_paid), params: { fee_paid: { registration_number: @fee_paid.registration_number, semester_id: @fee_paid.semester_id } }
    assert_redirected_to fee_paid_url(@fee_paid)
  end

  test "should destroy fee_paid" do
    assert_difference("FeePaid.count", -1) do
      delete fee_paid_url(@fee_paid)
    end

    assert_redirected_to fee_paids_url
  end
end
