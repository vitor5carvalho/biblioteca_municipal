require "test_helper"

class SessoesControllerTest < ActionDispatch::IntegrationTest
  test "should get new" do
    get sessoes_new_url
    assert_response :success
  end

  test "should get create" do
    get sessoes_create_url
    assert_response :success
  end

  test "should get destroy" do
    get sessoes_destroy_url
    assert_response :success
  end
end
