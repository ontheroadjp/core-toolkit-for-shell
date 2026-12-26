# 開発と運用

## ツール本体

ビルドは不要。`backup.sh` と `shell-stash.sh` は直接実行し、`dirmarks.fnc` は対話シェルから source する（根拠: `README.md` の Installation）。

## ドキュメントサイト

| 目的 | コマンド | 根拠 |
|---|---|---|
| 依存の導入 | `npm ci` | `.github/workflows/deploy.yml:jobs.build` |
| 開発サーバー | `npm run docs:dev` | `package.json:scripts.docs:dev` |
| ビルド | `npm run docs:build` | `package.json:scripts.docs:build` |
| ビルド結果の確認 | `npm run docs:preview` | `package.json:scripts.docs:preview` |

出力先は `docs/.vitepress/dist/` で、git の管理対象外（根拠: `.gitignore`）。CI と公開では Node.js 22 を使う（根拠: `.github/workflows/ci.yml:jobs.docs`、`.github/workflows/deploy.yml:jobs.build`）。

テストの実行方法は `test.md`、CI と公開の流れは `cicd.md` に記載する。
