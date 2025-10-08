require "test_helper"

class RecuperacaoSenhasControllerTest < ActionDispatch::IntegrationTest
  test "should get new" do
    get recuperacao_senhas_new_url
    assert_response :success
  end

  test "should get create" do
    get recuperacao_senhas_create_url
    assert_response :success
  end

  test "should get edit" do
    get recuperacao_senhas_edit_url
    assert_response :success
  end

  test "should get update" do
    get recuperacao_senhas_update_url
    assert_response :success
  end
end
