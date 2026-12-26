# テスト

## 実行方法

| 目的 | コマンド |
|---|---|
| bash の構文 | `bash -n backup/backup.sh && bash -n shell-stash/shell-stash.sh && bash -n tests/test_dirmarks.sh` |
| zsh の構文 | `zsh -n dirmarks/dirmarks.fnc` |
| dirmarks の動作 | `bash tests/test_dirmarks.sh zsh` |

## dirmarks の動作テスト

`tests/test_dirmarks.sh` は、引数で受け取ったシェルごとに `dirmarks.fnc` を source して alias を実行する。利用者のマークやシェル設定に触れないよう、HOME を一時ディレクトリに変え、シェルの設定ファイルを読まず、`fzf` を偽のコマンドに置き換える（根拠: `tests/test_dirmarks.sh:run_case`）。

## 対象に含まれないもの

- bash での `dirmarks.fnc`: 構文エラーで source できないため（`docs/L3_implementation/specification_summary.md` の dirmarks を参照）。テストスクリプト自体は引数に `bash` を受け付ける。
- 空白を含むパスへの `m`・`n` と、マークがない状態の `marks`: 期待どおりに動かないため（同上）。
- `backup.sh` と `shell-stash.sh` の動作: テストがなく、構文だけを確認する。
