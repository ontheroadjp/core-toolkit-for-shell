# プロジェクト概要

## 目的

日常のターミナル作業のための軽量なシェルユーティリティ集（根拠: `README.md:3`）。

## 主要機能

| ツール | 形態 | 機能 | 実装 |
|---|---|---|---|
| backup | 実行スクリプト | tar.gz へのバックアップと復元 | `backup/backup.sh` |
| dirmarks | source する関数と alias | ディレクトリのマークと移動 | `dirmarks/dirmarks.fnc` |
| shell-stash | 実行スクリプト | ファイルの一時置き場 | `shell-stash/shell-stash.sh` |

`dirmarks` だけが source 形式なのは、呼び出し元シェルのカレントディレクトリを変えるため（根拠: `README.md` の Installation）。

## 技術スタック

- シェル: `backup` と `shell-stash` の shebang は `/bin/bash`（根拠: `backup/backup.sh:1`、`shell-stash/shell-stash.sh:1`）。
- 外部コマンド: `fzf`。`marks` と、名前を省略した pop で使う（根拠: `dirmarks/dirmarks.fnc:27`、`shell-stash/shell-stash.sh:60`）。
- ドキュメントサイト: VitePress 1.6.4（根拠: `package-lock.json` の `node_modules/vitepress`）。英語・日本語・中国語の3言語（根拠: `docs/.vitepress/config.mts:locales`）。
- 本番依存の npm パッケージはない（根拠: `package.json`）。

## 未確認事項

- ライセンス
    - 何が未確認か: 適用されるライセンス。`package.json:license` は ISC、`docs/.vitepress/config.mts:themeConfig.footer` は MIT としている。
    - なぜ確定できないか: 値が食い違い、LICENSE ファイルもない。
    - 何を見れば確定できるか: リポジトリ所有者の決定、またはリポジトリルートに置かれる LICENSE ファイル。
