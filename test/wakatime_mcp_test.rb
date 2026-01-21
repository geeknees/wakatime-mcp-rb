# frozen_string_literal: true

require_relative "test_helper"
require "wakatime_mcp"

class WakatimeMcpTest < Minitest::Test
  def setup
    @original_api_key = ENV["WAKATIME_API_KEY"]
    ENV["WAKATIME_API_KEY"] = "test_api_key"
  end

  def teardown
    ENV["WAKATIME_API_KEY"] = @original_api_key
  end

  def test_version_constant
    refute_nil WakatimeMcp::VERSION
    assert_equal "0.0.1", WakatimeMcp::VERSION
  end

  def test_wakatime_get_without_api_key
    ENV.delete("WAKATIME_API_KEY")
    
    error = assert_raises(RuntimeError) do
      WakatimeMcp.wakatime_get("users/current/summaries", {})
    end
    
    assert_match(/WAKATIME_API_KEY/, error.message)
  end

  def test_wakatime_get_with_valid_response
    stub_request(:get, "https://api.wakatime.com/api/v1/users/current/summaries?end=2025-01-07&start=2025-01-01")
      .with(
        headers: {
          'Accept' => 'application/json',
          'Authorization' => "Basic #{Base64.strict_encode64('test_api_key')}"
        }
      )
      .to_return(
        status: 200,
        body: '{"data": [{"total": 3600}]}',
        headers: { 'Content-Type' => 'application/json' }
      )

    result = WakatimeMcp.wakatime_get("users/current/summaries", {
      start: "2025-01-01",
      end: "2025-01-07"
    })
    
    assert_equal '{"data": [{"total": 3600}]}', result
  end

  def test_wakatime_get_with_error_response
    stub_request(:get, "https://api.wakatime.com/api/v1/users/current/summaries?end=2025-01-07&start=2025-01-01")
      .to_return(status: 401, body: "Unauthorized")

    error = assert_raises(RuntimeError) do
      WakatimeMcp.wakatime_get("users/current/summaries", {
        start: "2025-01-01",
        end: "2025-01-07"
      })
    end
    
    assert_match(/401/, error.message)
    assert_match(/Unauthorized/, error.message)
  end

  def test_today_ymd_format
    ymd = WakatimeMcp.today_ymd("Asia/Tokyo")
    assert_match(/^\d{4}-\d{2}-\d{2}$/, ymd)
  end

  def test_today_ymd_with_utc
    ymd = WakatimeMcp.today_ymd("UTC")
    assert_match(/^\d{4}-\d{2}-\d{2}$/, ymd)
  end

  def test_today_ymd_with_invalid_timezone
    # Invalid timezone should fallback to UTC
    ymd = WakatimeMcp.today_ymd("Invalid/Timezone")
    assert_match(/^\d{4}-\d{2}-\d{2}$/, ymd)
  end
end
