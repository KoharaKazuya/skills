# スピナーのヒントの非表示

設定の `spinnerTipsEnabled` を `false` にして、待ち時間にスピナーの行に出るヒント(`Tip: Use Plan Mode to ...` のような、Claude Code の機能紹介)を、すべて消す。

- **推奨値**: `false`。ヒントは英語で表示されるので、日本語で使う人の多くは読まない。また、待ち時間にヒントを読んで時間を潰すことがないよう、ノイズを除く。

  ```json
  "spinnerTipsEnabled": false
  ```
- `spinnerTipsOverride` では、消せない。`excludeDefault` は、ユーザー設定・`--settings`・managed 設定からしか効かず、プロジェクト(`.claude/settings.json`)とローカル(`.claude/settings.local.json`)からは、文字列のヒントを足すことしかできない。また、自分のヒントが 1 つも読み込めないときは、既定のヒントに戻る。`spinnerTipsEnabled` は、どのファイルからでも効き、`spinnerTipsOverride` で足したヒントも、まとめて消す(公式の settings reference で確認)。
- **書き込み先**: 選ばれた反映先。
- すでに値があって違うときは、変更前の値を示して確認する(自動のときも)。
