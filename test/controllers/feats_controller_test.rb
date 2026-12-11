require "test_helper"

class FeatsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @feat = feats(:one)
  end

  test "should get index" do
    get feats_url
    assert_response :success
  end

  test "should get new" do
    get new_feat_url
    assert_response :success
  end

  test "should create feat" do
    assert_difference("Feat.count") do
      post feats_url, params: { feat: { category: @feat.category, description: @feat.description, key: @feat.key, modifiers: @feat.modifiers, name: @feat.name, prerequisites: @feat.prerequisites } }
    end

    assert_redirected_to feat_url(Feat.last)
  end

  test "should show feat" do
    get feat_url(@feat)
    assert_response :success
  end

  test "should get edit" do
    get edit_feat_url(@feat)
    assert_response :success
  end

  test "should update feat" do
    patch feat_url(@feat), params: { feat: { category: @feat.category, description: @feat.description, key: @feat.key, modifiers: @feat.modifiers, name: @feat.name, prerequisites: @feat.prerequisites } }
    assert_redirected_to feat_url(@feat)
  end

  test "should destroy feat" do
    assert_difference("Feat.count", -1) do
      delete feat_url(@feat)
    end

    assert_redirected_to feats_url
  end
end
