# 整合性確認

同じ事実が複数の場所に書かれているため、変更時は次の組を揃える。

| 変更する内容 | 揃える場所 |
|---|---|
| ツールのコマンド・alias・環境変数 | 実装、各ツールの `README.md`、`docs/<tool>.md`、`docs/ja/<tool>.md`、`docs/zh/<tool>.md` |
| ツールの概要 | ルートの `README.md`、`docs/index.md`、`docs/ja/index.md`、`docs/zh/index.md` |
| ツールの追加・削除 | 上記に加えて `docs/.vitepress/config.mts` の3言語分の sidebar |
| 公開 URL のパス | `docs/.vitepress/config.mts:base`。GitHub Pages が配信するパスと一致しないと、CSS と JavaScript を読み込めない |
| 内部向け文書のディレクトリ | `docs/.vitepress/config.mts:srcExclude` と `docs/.ai/repo.profile.json:doc_roots` |
| 検証コマンド | `.github/workflows/ci.yml` と `docs/.ai/repo.profile.json:commands` |

3言語のページは手書きで、生成や同期の仕組みはない（根拠: `package.json:scripts`）。
