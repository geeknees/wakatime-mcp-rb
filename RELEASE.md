# リリース手順（クイックリファレンス）

## 📋 チェックリスト

- [ ] テストが全て通る (`bundle exec rake test`)
- [ ] バージョン番号を更新 (`lib/wakatime_mcp.rb`)
- [ ] CHANGELOGを更新 (`CHANGELOG.md`)
- [ ] README.mdの変更を確認
- [ ] コミット済み

## 🚀 公開コマンド

```bash
# 1. テスト実行
bundle exec rake test

# 2. Gemをビルド
gem build wakatime-mcp.gemspec

# 3. RubyGemsにプッシュ
gem push wakatime-mcp-0.0.1.gem

# 4. Gitタグを作成してプッシュ
git tag v0.0.1
git push origin main
git push origin v0.0.1

# 5. ビルドファイルをクリーンアップ
rm wakatime-mcp-0.0.1.gem
```

## 🔍 公開後の確認

- https://rubygems.org/gems/wakatime-mcp
- `gem install wakatime-mcp` が動作するか確認（mcp-rbも自動的にインストールされる）

詳細は [PUBLISHING.md](PUBLISHING.md) を参照してください。
