require "application_system_test_case"

class FeePaidsTest < ApplicationSystemTestCase
  setup do
    @fee_paid = fee_paids(:one)
  end

  test "visiting the index" do
    visit fee_paids_url
    assert_selector "h1", text: "Fee paids"
  end

  test "should create fee paid" do
    visit fee_paids_url
    click_on "New fee paid"

    fill_in "Registration number", with: @fee_paid.registration_number
    fill_in "Semester", with: @fee_paid.semester_id
    click_on "Create Fee paid"

    assert_text "Fee paid was successfully created"
    click_on "Back"
  end

  test "should update Fee paid" do
    visit fee_paid_url(@fee_paid)
    click_on "Edit this fee paid", match: :first

    fill_in "Registration number", with: @fee_paid.registration_number
    fill_in "Semester", with: @fee_paid.semester_id
    click_on "Update Fee paid"

    assert_text "Fee paid was successfully updated"
    click_on "Back"
  end

  test "should destroy Fee paid" do
    visit fee_paid_url(@fee_paid)
    click_on "Destroy this fee paid", match: :first

    assert_text "Fee paid was successfully destroyed"
  end
end
