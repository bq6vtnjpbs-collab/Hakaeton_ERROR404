require "test_helper"

class ValidatorsControllerTest < ActionDispatch::IntegrationTest
  test "should get show" do
    get validators_show_url
    assert_response :success
  end
end
