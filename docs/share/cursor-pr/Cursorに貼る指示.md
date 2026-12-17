# Cursor エージェントへの指示（コピー用）

```
senkyo2027 で PR するときは docs/share/cursor-pr/WORKFLOW.md に従い、create-pr.sh を使う。

手順:
1. リポジトリ root で git pull → ブランチ作成 → 変更を commit → push
2. docs/share/cursor-pr/pull-request-template.md の構成で pr-body.md を日本語で作成
3. ./scripts/create-pr.sh "（適切なタイトル）" pr-body.md で PR 作成
4. マイルストーンは scripts が JST の YYYYMM-ichini を自動 ensure する

記入例は docs/share/cursor-pr/pr-body-example.md を参照。
```