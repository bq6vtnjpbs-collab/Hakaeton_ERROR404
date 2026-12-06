require "test_helper"

class ReviewersControllerTest < ActionDispatch::IntegrationTest
  test "should get show" do
    get reviewers_show_url
    assert_response :success
  end
end
