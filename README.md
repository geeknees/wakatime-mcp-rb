# 🚀 wakatime-mcp-rb

[![MIT License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

WakaTime MCP server の Ruby 実装です。WakaTime Summaries API をラップし、stdio 経由で MCP ツールを公開します。

## 📋 概要

主な機能:

- 🔐 `WAKATIME_API_KEY` で認証
- 📊 日次サマリと今日のサマリを公開
- 💎 Ruby と mcp-rb を使用

## 🚀 クイックスタート

### インストール

#### 方法1: GitHubからインストール（推奨）

```bash
# mcp-rbをインストール
git clone https://github.com/funwarioisii/mcp-rb.git
cd mcp-rb
gem build mcp-rb.gemspec
gem install ./mcp-rb-*.gem

# wakatime-mcp-rbをインストール
cd ..
git clone https://github.com/yourusername/wakatime-mcp-rb.git
cd wakatime-mcp-rb
gem build wakatime-mcp.gemspec
gem install ./wakatime-mcp-*.gem
```

#### 方法2: ローカル開発

```bash
bundle install
```

### 実行

```bash
export WAKATIME_API_KEY="YOUR_API_KEY"

# gemをインストールした場合
wakatime_mcp

# ローカル開発の場合
./bin/wakatime_mcp
```

## 🤖 MCP 設定

Claude Desktop などの MCP クライアント設定例:

### gemをインストールした場合

```json
{
  "mcpServers": {
    "wakatime": {
      "command": "wakatime_mcp",
      "env": {
        "WAKATIME_API_KEY": "YOUR_API_KEY"
      }
    }
  }
}
```

### ローカル開発の場合

```json
{
  "mcpServers": {
    "wakatime": {
      "command": "/path/to/wakatime-mcp-rb/bin/wakatime_mcp",
      "env": {
        "WAKATIME_API_KEY": "YOUR_API_KEY"
      }
    }
  }
}
```

## 🧰 利用可能なツール

### `wakatime_summaries`

指定期間の日次サマリを取得します。

```json
{
  "tool": "wakatime_summaries",
  "arguments": {
    "start": "2025-01-01",
    "end": "2025-01-07",
    "project": "my-project",
    "timezone": "Asia/Tokyo"
  }
}
```

パラメータ:
- `start` (必須): 開始日 (YYYY-MM-DD)
- `end` (必須): 終了日 (YYYY-MM-DD)
- `project` (オプション): プロジェクト名でフィルタ
- `timezone` (オプション): タイムゾーン (例: Asia/Tokyo)

### `wakatime_today`

今日のサマリを取得します（デフォルトは Asia/Tokyo）。

```json
{
  "tool": "wakatime_today",
  "arguments": {
    "project": "my-project",
    "timezone": "Asia/Tokyo"
  }
}
```

パラメータ:
- `project` (オプション): プロジェクト名でフィルタ
- `timezone` (オプション): タイムゾーン (デフォルト: Asia/Tokyo)

## ⚙️ 設定

| 環境変数 | 説明 | 必須 |
| --- | --- | --- |
| `WAKATIME_API_KEY` | WakaTime API キー | ✅ |

WakaTime API キーは [WakaTime Settings](https://wakatime.com/settings/account) から取得できます。

## 🧪 テスト

```bash
# 全てのテストを実行
bundle exec rake test

# または
bundle exec rake
```

テストには以下のgemが使用されています:
- minitest - テストフレームワーク
- minitest-reporters - カラフルなテスト出力
- webmock - HTTPリクエストのモック

## 📚 参考

- [WakaTime MCP (TypeScript版)](https://github.com/geeknees/wakatime-mcp)
- [mcp-rb](https://github.com/funwarioisii/mcp-rb)
- [WakaTime API Documentation](https://wakatime.com/developers)

## 📝 ライセンス

MIT
