# RubyGems 公開手順

このドキュメントでは、wakatime-mcp gemをRubyGems.orgに公開する手順を説明します。

## 前提条件

1. [RubyGems.org](https://rubygems.org/) のアカウントを持っていること
2. ローカル環境で `~/.gem/credentials` が設定されていること

### 初回のみ: RubyGems 認証情報の設定

```bash
# RubyGems.orgにログイン（初回のみ）
gem signin
# または
curl -u YOUR_USERNAME https://rubygems.org/api/v1/api_key.yaml > ~/.gem/credentials
chmod 0600 ~/.gem/credentials
```

## 公開前のチェックリスト

### 1. バージョンを更新

`lib/wakatime_mcp.rb` のバージョンを更新:

```ruby
module WakatimeMcp
  VERSION = "0.0.2"  # 新しいバージョン
end
```

### 2. CHANGELOGを更新

変更内容を記録:

```markdown
## [0.0.2] - 2026-01-21

### Added
- 新機能の説明

### Fixed
- バグ修正の説明
```

### 3. テストを実行

```bash
bundle exec rake test
```

全てのテストが通ることを確認。

### 4. Gemをビルド

```bash
gem build wakatime-mcp.gemspec
```

成功すると `wakatime-mcp-X.Y.Z.gem` ファイルが作成されます。

### 5. ローカルでテスト（オプション）

```bash
gem install ./wakatime-mcp-X.Y.Z.gem --local
wakatime_mcp
# 動作確認後
gem uninstall wakatime-mcp
```

## 公開手順

### 1. Gemをプッシュ

```bash
gem push wakatime-mcp-X.Y.Z.gem
```

### 2. 成功を確認

- https://rubygems.org/gems/wakatime-mcp にアクセス
- 新しいバージョンが表示されることを確認

### 3. Gitタグを作成

```bash
git add .
git commit -m "Release v0.0.2"
git tag v0.0.2
git push origin main
git push origin v0.0.2
```

## トラブルシューティング

### 依存関係の問題

mcp-rbはRubyGems.orgに公開されているため、`gem install wakatime-mcp`で自動的にインストールされます。

もし手動でインストールが必要な場合：

```bash
gem install mcp-rb
gem install wakatime-mcp
```

## バージョニングポリシー

[Semantic Versioning](https://semver.org/) に従います:

- **MAJOR** (X.0.0): 互換性のない API の変更
- **MINOR** (0.X.0): 後方互換性のある機能の追加
- **PATCH** (0.0.X): 後方互換性のあるバグ修正

## プレリリース版の公開

ベータ版などをリリースする場合:

```bash
# バージョンを "0.1.0.beta.1" などに設定
gem build wakatime-mcp.gemspec
gem push wakatime-mcp-0.1.0.beta.1.gem --pre
```

## Yanking（取り消し）

公開後に問題が見つかった場合:

```bash
gem yank wakatime-mcp -v X.Y.Z
```

注意: yankは最終手段です。可能な限り新しいバージョンをリリースしてください。

## 参考リンク

- [RubyGems Guides - Publishing](https://guides.rubygems.org/publishing/)
- [RubyGems Guides - Security](https://guides.rubygems.org/security/)
- [Semantic Versioning](https://semver.org/)
