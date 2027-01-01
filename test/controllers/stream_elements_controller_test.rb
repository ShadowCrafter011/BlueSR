require "test_helper"
require_relative "../support/authentication_helper"

class StreamElementsControllerTest < ActionDispatch::IntegrationTest
  include AuthenticationHelper

  test "the truth" do
    assert true
  end

  test "Can catch fish" do
    assert_difference "FishCommand.count", 1 do
      get api_fish_url(username: "egg", token: api_token)
      assert_response :success
    end
  end

  test "No fish get caught when no username is provided" do
    assert_difference "FishCommand.count", 0 do
      get api_fish_url(token: api_token)
      assert_response :success
    end
  end

  test "Trolling chatter with 1 fish" do
    20.times do
      assert_difference "FishCommand.count", 1 do
        get api_fish_url(username: "MyString", token: api_token)
        assert_response :success
        assert_equal FishCommand.last.amount, 1
      end
    end
  end

  test "Trolling chatter with 67 fish" do
    AmountTroll.create username: "aaron", amount: 67
    20.times do
      assert_difference "FishCommand.count", 1 do
        get api_fish_url(username: "aaron", token: api_token)
        assert_response :success
        assert_equal FishCommand.last.amount, 67
      end
    end
  end

  test "Trolling chatter with -1 fish" do
    AmountTroll.create username: "aaron", amount: -1
    20.times do
      assert_difference "FishCommand.count", 1 do
        get api_fish_url(username: "aaron", token: api_token)
        assert_response :success
        assert_equal FishCommand.last.amount, -1
      end
    end
  end
end
