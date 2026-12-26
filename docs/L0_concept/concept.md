# コンセプト

既存の README と実装から確認できる事実だけを記載する。

## 目的

日常のターミナル作業のための、軽量なシェルユーティリティ集を提供する（根拠: `README.md:3`、`package.json:description`）。

## 解決する問題

- ファイルやディレクトリのバックアップと復元を、短いコマンドで行う（根拠: `backup/README.md:3`）。
- ディレクトリに印を付け、1文字の alias で移動する（根拠: `dirmarks/README.md:3`）。
- ファイルやディレクトリを一時置き場に移し、別の場所で取り出す（根拠: `shell-stash/README.md:3`）。

## 対象ユーザー

zsh または bash のターミナルを使う人（根拠: `README.md` の Requirements）。

## 設計上の制約

- `dirmarks` は呼び出し元シェルのカレントディレクトリを変えるため、source して使う（根拠: `README.md` の Installation）。
