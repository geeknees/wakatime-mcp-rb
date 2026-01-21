# frozen_string_literal: true

require "net/http"
require "json"
require "base64"
require "date"

module WakatimeMcp
  VERSION = "0.0.1"

  # WakaTime API helper
  def self.wakatime_get(path, params = {})
    api_key = ENV["WAKATIME_API_KEY"]
    raise "環境変数 WAKATIME_API_KEY が未設定です（WakaTimeのAPI Key）。" unless api_key

    uri = URI("https://api.wakatime.com/api/v1/#{path}")
    uri.query = URI.encode_www_form(params.compact)

    # WakaTime uses Basic auth with API key as username
    auth = Base64.strict_encode64(api_key)
    
    req = Net::HTTP::Get.new(uri)
    req["Authorization"] = "Basic #{auth}"
    req["Accept"] = "application/json"

    res = Net::HTTP.start(uri.hostname, uri.port, use_ssl: true) do |http|
      http.request(req)
    end

    unless res.is_a?(Net::HTTPSuccess)
      raise "WakaTime API error: #{res.code}\n#{res.body}"
    end

    res.body
  end

  # Get today's date in YYYY-MM-DD format for a given timezone
  def self.today_ymd(timezone = "Asia/Tokyo")
    # Ruby's Time with timezone support
    time = Time.now.getlocal(timezone)
    time.strftime("%Y-%m-%d")
  rescue ArgumentError
    # Fallback to UTC if timezone is invalid
    Time.now.utc.strftime("%Y-%m-%d")
  end
end
