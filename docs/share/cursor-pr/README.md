# チーム共有：Cursor から PR（senkyo2027）

## 一言（Backlog / Slack / Cursor ルール用）

**senkyo2027 で PR するときは `docs/share/cursor-pr/WORKFLOW.md` に従い、`create-pr.sh` を使う。**

リポジトリ: https://github.com/kamimura-ichini/senkyo2027

---

## このフォルダの中身

| ファイル | 用途 |
|----------|------|
| [WORKFLOW.md](./WORKFLOW.md) | クローン〜push〜PR までの手順（**本編**） |
| [初回セットアップ.md](./初回セットアップ.md) | `gh` インストール・ログイン・権限 |
| [Cursorに貼る指示.md](./Cursorに貼る指示.md) | エージェントへのコピペ用 |
| [pull-request-template.md](./pull-request-template.md) | PR 本文のひな型（`pr-body.md` 作成用） |
| [pr-body-example.md](./pr-body-example.md) | 記入例 |

実行スクリプトはリポジトリ直下（このフォルダの外）です。

| パス | 用途 |
|------|------|
| `scripts/create-pr.sh` | 月次マイルストーン ensure ＋ `gh pr create` |
| `scripts/ensure-monthly-milestone.sh` | `YYYYMM-ichini` の作成のみ |

`.github/pull_request_template.md` は GitHub が PR 画面で読み込む用（内容は `pull-request-template.md` と同期）。

---

## 最短コマンド（リポジトリ root で）

```bash
chmod +x scripts/*.sh
./scripts/create-pr.sh "PRタイトル" pr-body.md
```

`pr-body.md` は Cursor で `pull-request-template.md` を埋めて作成する。