# frozen_string_literal: true

require "mcp"
require_relative "../wakatime_mcp"

name "wakatime-mcp"
version WakatimeMcp::VERSION

tool "wakatime_summaries" do
  description "WakaTime Summaries API を叩き、指定期間の日次サマリ(JSON)を返します。"
  
  argument :start, String, required: true, description: "YYYY-MM-DD"
  argument :end, String, required: true, description: "YYYY-MM-DD"
  argument :project, String, required: false, description: "プロジェクト名でフィルタ"
  argument :timezone, String, required: false, description: "例: Asia/Tokyo"

  call do |args|
    WakatimeMcp.wakatime_get("users/current/summaries", {
      start: args[:start],
      end: args[:end],
      project: args[:project],
      tz: args[:timezone]
    })
  end
end

tool "wakatime_today" do
  description "今日のサマリ(JSON)を返します（Asia/Tokyo をデフォルトにします）。"
  
  argument :project, String, required: false, description: "プロジェクト名でフィルタ"
  argument :timezone, String, required: false, description: "例: Asia/Tokyo"

  call do |args|
    tz = args[:timezone] || "Asia/Tokyo"
    ymd = WakatimeMcp.today_ymd(tz)
    
    WakatimeMcp.wakatime_get("users/current/summaries", {
      start: ymd,
      end: ymd,
      project: args[:project],
      tz: tz
    })
  end
end
