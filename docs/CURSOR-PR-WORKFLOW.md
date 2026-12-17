# Cursor から PR を出す（月次マイルストーン付き）

リポジトリ: [kamimura-ichini/senkyo2027](https://github.com/kamimura-ichini/senkyo2027)

マイルストーン名は **JST の年月 + 固定サフィックス** です。

| 例（2026年12月） | `202612-ichini` |
|------------------|-----------------|
| 形式 | `YYYYMM-ichini` |

---

## 初回セットアップ

```bash
gh repo clone kamimura-ichini/senkyo2027
cd senkyo2027
gh auth status   # kamimura-ichini で repo スコープがあること
chmod +x scripts/*.sh
```

---

## いつもの流れ（推奨）

```bash
cd senkyo2027
git pull origin main
git checkout -b feature/your-topic

# 編集 …

git add -A
git commit -m "説明のあるメッセージ"
git push -u origin HEAD
```

PR 本文を用意してから（例: `pr-body.md` を Cursor で生成）:

```bash
./scripts/create-pr.sh "PRのタイトル" pr-body.md
```

`create-pr.sh` は内部で次を行います。

1. `./scripts/ensure-monthly-milestone.sh` … 今月の `YYYYMM-ichini` が無ければ GitHub API で作成（閉じていれば reopen）
2. `gh pr create --milestone "YYYYMM-ichini"` … マイルストーン付きで PR 作成

---

## マイルストーンだけ確認・作成する

```bash
./scripts/ensure-monthly-milestone.sh
# 標準出力に 202612-ichini のようなタイトルが出る
```

一覧:

```bash
gh api 'repos/kamimura-ichini/senkyo2027/milestones?state=all' \
  --jq '.[] | "\(.title) [\(.state)]"'
```

---

## 手動で PR を出す場合

```bash
MILESTONE="$(./scripts/ensure-monthly-milestone.sh)"
gh pr create \
  --title "タイトル" \
  --body-file pr-body.md \
  --milestone "$MILESTONE"
```

---

## Cursor への指示例（コピー用）

```
kamimura-ichini/senkyo2027 で作業してください。

1. git pull してブランチを切り、変更をコミット・push
2. .github/pull_request_template.md の構成で pr-body.md を日本語で作成
3. ./scripts/create-pr.sh "（適切なタイトル）" pr-body.md で PR 作成
4. マイルストーンは scripts が JST の YYYYMM-ichini を ensure するので、そのまま実行してよい
```

---

## 環境変数（任意）

| 変数 | 既定 | 意味 |
|------|------|------|
| `GH_REPO` | `gh repo view` の結果 | `owner/repo` |
| `MILESTONE_SUFFIX` | `ichini` | マイルストーン末尾 |
| `TZ` | スクリプト内で `Asia/Tokyo` | 年月の基準 |

---

## トラブルシュート

| 現象 | 対処 |
|------|------|
| `gh: Not logged in` | `gh auth login` |
| マイルストーン作成 403 | リポジトリの write 権限・トークン scope を確認 |
| `--milestone` で見つからない | タイトル完全一致か確認（`ensure-monthly-milestone.sh` の出力をそのまま使う） |
| zsh で `?state=all` が壊れる | API パスを **シングルクォート** で囲む |

---

## 社内 PR テンプレとの関係

詳細な記入例・チェックリストの説明は、親リポジトリの `docs/社内プルリクテンプレート.md`（db-explorer 側）を参照。  
本リポジトリの `.github/pull_request_template.md` は GitHub / `gh pr create --body-file` 用の本文ひな型です。