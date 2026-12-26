# CI/CD

## PR の検証（`.github/workflows/ci.yml`）

main 向けの PR で動く。権限は `contents: read` だけで、公開は行わない。

| ジョブ | 内容 |
|---|---|
| `shell` | bash スクリプトの `bash -n`、`dirmarks.fnc` の `zsh -n`、dirmarks の動作テスト |
| `docs` | `npm ci`、`npm run docs:build`、内部向け文書がビルド結果に含まれないことの確認 |

`docs` ジョブがビルド結果を調べるのは、`docs/` が公開サイトのソースを兼ね、除外設定の漏れがそのまま公開につながるため。

`dirmarks.fnc` の `bash -n` と、bash での動作テストは対象に含まれない（理由は `test.md`）。

## サイトの公開（`.github/workflows/deploy.yml`）

main への push のうち `docs/**`、`package.json`、`package-lock.json` のいずれかを変更するもの、または手動実行で動く。サイトをビルドし、GitHub Pages に公開する。内部向け文書だけの変更も `docs/**` に当たるため、公開処理が動く。
