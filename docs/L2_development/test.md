# テスト

## 実行方法

| 目的 | コマンド |
|---|---|
| bash の構文 | `for file in backup/backup.sh dirmarks/dirmarks.fnc shell-stash/shell-stash.sh tests/*.sh; do bash -n "$file" \|\| exit 1; done` |
| zsh の構文 | `zsh -n dirmarks/dirmarks.fnc` |
| dirmarks の動作 | `bash tests/test_dirmarks.sh zsh bash` |
| shell-stash の動作 | `bash tests/test_shell_stash.sh` |

## dirmarks の動作テスト

`tests/test_dirmarks.sh` は、引数で受け取ったシェルごとに `dirmarks.fnc` を source して alias を実行する。利用者のマークやシェル設定に触れないよう、HOME を一時ディレクトリに変え、シェルの設定ファイルを読まず、`fzf` を偽のコマンドに置き換える（根拠: `tests/test_dirmarks.sh:run_case`）。

## shell-stash の動作テスト

`tests/test_shell_stash.sh` は、取り出し（`p`）の後に残ったファイルの配置を調べる。選択のキャンセルや、一時置き場の外を指す名前で、一時置き場自体が移動しないことを確認する。ケースごとに一時ディレクトリの置き場を使い、利用者の一時置き場には触れない（根拠: `tests/test_shell_stash.sh:run_case`）。

## 対象に含まれないもの

- `backup.sh` の動作と、`shell-stash.sh` の取り出し以外の動作: テストがなく、構文だけを確認する。
