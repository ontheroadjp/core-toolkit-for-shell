# リポジトリ構造

| パス | 責務 |
|---|---|
| `backup/` | backup の実装（`backup.sh`）と README |
| `dirmarks/` | dirmarks の実装（`dirmarks.fnc`）と README |
| `shell-stash/` | shell-stash の実装（`shell-stash.sh`）と README |
| `tests/` | 動作テスト（`test_dirmarks.sh`、`test_shell_stash.sh`） |
| `docs/*.md`、`docs/ja/`、`docs/zh/` | 公開サイトのページ（英語、日本語、中国語） |
| `docs/.vitepress/` | 公開サイトの設定 |
| `docs/.ai/`、`docs/L0_concept/`〜`docs/L3_implementation/` | 内部向けの設計文書。公開サイトには含めない |
| `.github/workflows/` | PR の検証（`ci.yml`）とサイトの公開（`deploy.yml`） |
| `AGENTS.md` | AI 運用の起点 |
| `package.json`、`package-lock.json` | 公開サイトのビルド定義と依存 |

`docs/` は公開サイトのソースでもあるため、内部向けの文書は `docs/.vitepress/config.mts:srcExclude` で除外している。内部向けのディレクトリを増やす場合は、同じ設定への追加が必要になる。

モノレポ構成（`apps/`、`packages/` 等）ではない。`.claude/` と `.codex/` の toolkit 資産は git の管理対象外（根拠: `.gitignore`）。
