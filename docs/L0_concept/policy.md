# ポリシー

実装から確認できる設計上の方針だけを記載する。

## 技術選定

- ツール本体はシェルで実装する。npm の依存はドキュメントサイト用の VitePress だけで、devDependencies に置く（根拠: `package.json:devDependencies`）。
- 各ツールは専用ディレクトリの1ファイルで完結し、他のツールに依存しない（根拠: `backup/backup.sh`、`dirmarks/dirmarks.fnc`、`shell-stash/shell-stash.sh`）。

## データの保存先

- 永続データは `~/.local/share/` 配下に置き、環境変数で変更できるようにする（根拠: `dirmarks/dirmarks.fnc:5-7`、`shell-stash/shell-stash.sh:18`）。
