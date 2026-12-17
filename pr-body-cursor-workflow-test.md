## チケット・関連リンク

| 種別 | URL |
|------|-----|
| Backlog | （未リンク） |
| GitHub Issue | なし（運用ドキュメント・スクリプト追加） |
| 関連調査・前回PR | なし |

## 概要

Cursor から `gh` で PR を出すとき、月次マイルストーン `YYYYMM-ichini` を自動 ensure して紐づける手順がなかったため、スクリプトと手順書を追加した。本 PR はその動作確認用（マイルストーン新規作成 → PR 紐づけ）でもある。

## やったこと

- `scripts/ensure-monthly-milestone.sh` … JST の年月で `YYYYMM-ichini` を検索し、無ければ API で作成（closed は reopen）
- `scripts/create-pr.sh` … 上記の後 `gh pr create --milestone` を実行
- `docs/CURSOR-PR-WORKFLOW.md` … クローンから PR までの手順・Cursor 指示例
- `.github/pull_request_template.md` … 社内向け PR 本文テンプレ

## チェック項目

- [x] ローカルでの動作確認
- [ ] テストの追加・修正（対象外：シェル＋ドキュメント）

**確認内容**

- `ensure-monthly-milestone.sh` が空のマイルストーン一覧で create すること
- `create-pr.sh` で本 PR が作成され、マイルストーンに表示されること

## デプロイ時の備考

特になし（通常のアプリデプロイのみ）。GitHub 上のマイルストーン・PR のみ。

## 動作確認方法

### 準備

- `gh auth login` 済み、`kamimura-ichini/senkyo2027` への push 権限

### 手順

1. リポジトリの Issues → Milestones で `202612-ichini`（当月）が作成されていること
2. 本 PR のサイドバーで同じマイルストーンが選択されていること
3. `docs/CURSOR-PR-WORKFLOW.md` の手順どおり `create-pr.sh` を再実行できること

### 期待結果

- マイルストーンが 1 件以上あり、本 PR がその中に含まれる

## 特にレビューして欲しい点

- マイルストーン命名（`YYYYMM-ichini`）と JST 基準で問題ないか
- スクリプトの置き場所・README へのリンク要否