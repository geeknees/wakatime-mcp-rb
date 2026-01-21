# frozen_string_literal: true

require_relative "test_helper"
require "wakatime_mcp"

class IntegrationTest < Minitest::Test
  def setup
    @original_api_key = ENV["WAKATIME_API_KEY"]
    ENV["WAKATIME_API_KEY"] = "test_api_key_integration"
  end

  def teardown
    ENV["WAKATIME_API_KEY"] = @original_api_key
  end

  def test_summaries_endpoint_with_all_parameters
    stub_request(:get, "https://api.wakatime.com/api/v1/users/current/summaries?end=2025-01-07&project=my-project&start=2025-01-01&tz=Asia%2FTokyo")
      .with(
        headers: {
          'Accept' => 'application/json',
          'Authorization' => "Basic #{Base64.strict_encode64('test_api_key_integration')}"
        }
      )
      .to_return(
        status: 200,
        body: JSON.generate({
          data: [{
            grand_total: { total_seconds: 7200 },
            projects: [{ name: "my-project", total_seconds: 7200 }]
          }]
        }),
        headers: { 'Content-Type' => 'application/json' }
      )

    result = WakatimeMcp.wakatime_get("users/current/summaries", {
      start: "2025-01-01",
      end: "2025-01-07",
      project: "my-project",
      tz: "Asia/Tokyo"
    })

    data = JSON.parse(result)
    assert_equal 7200, data["data"][0]["grand_total"]["total_seconds"]
  end

  def test_empty_params_are_not_sent
    # When params are nil, they should not be included in the query string
    stub_request(:get, "https://api.wakatime.com/api/v1/users/current/summaries?end=2025-01-07&start=2025-01-01")
      .to_return(
        status: 200,
        body: '{"data": []}',
        headers: { 'Content-Type' => 'application/json' }
      )

    result = WakatimeMcp.wakatime_get("users/current/summaries", {
      start: "2025-01-01",
      end: "2025-01-07",
      project: nil,
      tz: nil
    })

    assert_equal '{"data": []}', result
  end

  def test_today_ymd_returns_consistent_format
    tokyo_date = WakatimeMcp.today_ymd("Asia/Tokyo")
    utc_date = WakatimeMcp.today_ymd("UTC")

    # Both should be valid YYYY-MM-DD format
    assert_match(/^\d{4}-\d{2}-\d{2}$/, tokyo_date)
    assert_match(/^\d{4}-\d{2}-\d{2}$/, utc_date)

    # They might be different dates depending on the time
    assert tokyo_date.is_a?(String)
    assert utc_date.is_a?(String)
  end
end
