#!/usr/bin/env ruby
# frozen_string_literal: true

require "mcp"
require "net/http"
require "json"
require "base64"
require "date"

name "wakatime-mcp"
version "0.0.1"

# WakaTime API helper
def wakatime_get(path, params = {})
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
def today_ymd(timezone = "Asia/Tokyo")
  # Ruby's Time with timezone support
  time = Time.now.getlocal(timezone)
  time.strftime("%Y-%m-%d")
rescue ArgumentError
  # Fallback to UTC if timezone is invalid
  Time.now.utc.strftime("%Y-%m-%d")
end

tool "wakatime_summaries" do
  description "WakaTime Summaries API を叩き、指定期間の日次サマリ(JSON)を返します。"
  
  argument :start, String, required: true, description: "YYYY-MM-DD"
  argument :end, String, required: true, description: "YYYY-MM-DD"
  argument :project, String, required: false, description: "プロジェクト名でフィルタ"
  argument :timezone, String, required: false, description: "例: Asia/Tokyo"

  call do |args|
    json = wakatime_get("users/current/summaries", {
      start: args[:start],
      end: args[:end],
      project: args[:project],
      tz: args[:timezone]
    })
    json
  end
end

tool "wakatime_today" do
  description "今日のサマリ(JSON)を返します（Asia/Tokyo をデフォルトにします）。"
  
  argument :project, String, required: false, description: "プロジェクト名でフィルタ"
  argument :timezone, String, required: false, description: "例: Asia/Tokyo"

  call do |args|
    tz = args[:timezone] || "Asia/Tokyo"
    ymd = today_ymd(tz)
    
    json = wakatime_get("users/current/summaries", {
      start: ymd,
      end: ymd,
      project: args[:project],
      tz: tz
    })
    json
  end
end
