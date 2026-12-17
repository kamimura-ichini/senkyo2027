# Cursor から PR を出す（月次マイルストーン付き）

リポジトリ: [kamimura-ichini/senkyo2027](https://github.com/kamimura-ichini/senkyo2027)

マイルストーン名は **JST の年月 + 固定サフィックス** です。

| 例（2026年12月） | `202612-ichini` |
|------------------|-----------------|
| 形式 | `YYYYMM-ichini` |

初回のみ [初回セットアップ.md](./初回セットアップ.md) を実施してください。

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

PR 本文を用意してから（[pull-request-template.md](./pull-request-template.md) を Cursor で埋めた `pr-body.md` など）:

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

## 関連ドキュメント

- [README.md](./README.md) … 共有用入口・ファイル一覧
- [Cursorに貼る指示.md](./Cursorに貼る指示.md)
- [pr-body-example.md](./pr-body-example.md) … 記入例