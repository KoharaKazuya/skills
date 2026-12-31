---
name: claude-code-setup-recommended
description: Claude Code の推奨設定(言語、署名、ステータスライン、スピナーの動詞の固定、スピナーのヒントの非表示、全画面の focus 表示、ログの保持、更新チャンネル、アンケートの停止、フィードバックの無効化、エラー報告の停止、権限確認スキップの禁止、.gitignore)を、設定の反映先(settings.json か settings.local.json)と項目を選択肢で選んでもらい、自動または 1 項目ずつセットアップする。人間が `/claude-code-setup-recommended` で明示的に呼び出したときだけ使う。
disable-model-invocation: true
---

# 推奨設定のセットアップ

人間が明示的に呼び出したので、これから、Claude Code の推奨設定を整える。**推奨は、必須ではない。** 設定の反映先と、何を導入するかと、進め方は、最初に選択肢で、人間に選んでもらう。選ばれなかった項目は、触らない。

## 反映先

Claude Code の設定(`.claude/settings*.json`)は、次のどちらかに書く。**最初に、人間に選んでもらう。** 以降の「書き込み先」は、すべて、選ばれた反映先を指す。

| 反映先 | 意味 |
| --- | --- |
| `.claude/settings.json` | プロジェクト共通。バージョン管理の対象で、チームで共有される |
| `.claude/settings.local.json` | 個人用。バージョン管理の対象外で、自分だけに効く |

## 項目

選択肢に出す情報だけを、ここに書く。**各項目の手順と推奨値は、選ばれてから、「詳細」のファイルを読む。** 選ばれていない項目のファイルは、読まない。

| 項目 | 選択肢の説明 | 設定済みの判定(settings.json、settings.local.json、managed-settings.json の、どれかにある) | 詳細 |
| --- | --- | --- | --- |
| 言語 | 応答の言語を、使いたい言語に固定する | `language` がある | [references/language.md](references/language.md) |
| 署名 | コミットと PR に付く署名をなくす(ノイズになるため) | `attribution` が `false` | [references/attribution.md](references/attribution.md) |
| ステータスライン | ブランチ、モデル名、推論の強さ、コンテキストとレートリミットの使用率を 1 行で表示し、60 秒ごとに更新する | `statusLine` と `statusLine.refreshInterval` が、両方ある | [references/statusline.md](references/statusline.md) |
| 動詞 | 待ち時間の動詞(`Thinking…` など)を、毎回変わらない 1 語に固定する(ノイズになるため) | `spinnerVerbs` がある | [references/spinner-verbs.md](references/spinner-verbs.md) |
| ヒント | 待ち時間にスピナーに出る英語のヒントを、表示しない(読まれず、ノイズになるため) | `spinnerTipsEnabled` がある | [references/spinner-tips.md](references/spinner-tips.md) |
| 全画面の focus 表示 | 全画面表示にして、思考と最終回答を区別して見やすくする(`tui` と `viewMode` をまとめて設定する) | `tui` と `viewMode` が、両方ある | [references/focus-view.md](references/focus-view.md) |
| ログの保持 | 会話ログを、実質的に削除しない(約 10 年残す) | `cleanupPeriodDays` がある | [references/log-retention.md](references/log-retention.md) |
| 更新チャンネル | 自動更新を stable チャンネルにする(Claude Code の不具合に巻き込まれにくくするため) | `autoUpdatesChannel` がある | [references/update-channel.md](references/update-channel.md) |
| アンケートの停止 | 品質改善のアンケート(「How is Claude doing?」)を出さない | `env.CLAUDE_CODE_DISABLE_FEEDBACK_SURVEY` がある | [references/feedback-survey.md](references/feedback-survey.md) |
| フィードバックの無効化 | `/feedback`・`/bug`・`/share` を使えなくして、会話を、うっかり送らないようにする | `env.DISABLE_FEEDBACK_COMMAND` がある | [references/feedback-command.md](references/feedback-command.md) |
| エラー報告の停止 | エラー報告を Anthropic に送らない(秘密にしたい情報が混ざるのを避けるため) | `env.DISABLE_ERROR_REPORTING` がある | [references/error-reporting.md](references/error-reporting.md) |
| 権限確認スキップの禁止 | `--dangerously-skip-permissions`(権限確認をすべて飛ばすモード)に入れないようにする | `permissions.disableBypassPermissionsMode` がある | [references/bypass-permissions.md](references/bypass-permissions.md) |
| .gitignore | Claude Code の個人用ファイル(`settings.local.json`、`CLAUDE.local.md`、`worktrees/`)を、ルートの `.gitignore` に足す | ルートの `.gitignore` に、詳細のファイルの項目が、すべてある | [references/gitignore.md](references/gitignore.md) |

## 進め方

1. **反映先と進め方を聞く。** `AskUserQuestion` で、次の 2 つを、最初に 1 回の呼び出しでまとめて聞く。
   - 「反映先」(単一選択: `.claude/settings.json`、`.claude/settings.local.json`): 選択肢の説明は、上の「反映先」の表を使う
   - 「進め方」(単一選択): 「自動(推奨値で進め、最後に結果をまとめて報告する)」と「1 項目ずつ(変更の前に、内容を見せて確認する)」
2. **現状を調べる。** 次を読み、上の表の「設定済みの判定」を確かめる。
   - `.claude/settings.json` と `.claude/settings.local.json` の**両方**(なければ、未設定として扱う)
   - managed-settings.json(組織や環境が配る設定。後から上書きできない。Linux は `/etc/claude-code/managed-settings.json`、macOS は `/Library/Application Support/ClaudeCode/managed-settings.json`、Windows は `C:\Program Files\ClaudeCode\managed-settings.json`。なければ、未設定として扱う)
   - `.gitignore`(ルート)

   **どれかのファイルに設定済みなら、追加で設定しない。** 反映先に選ばれていないファイルや、managed-settings.json にあっても、同じ。managed-settings.json にあるものは、「managed で設定済み」と伝える(このファイルには、書かない)。すでにある値が、推奨値と違うときだけ、変えるかを確認する(自動のときも)。
3. **選択肢で質問する。** `AskUserQuestion` で、次の 4 つを 1 回の呼び出しでまとめて聞く(選択肢は 1 問に 4 つまでなので、分ける)。
   - 「表示の設定」(複数選択): ステータスライン、動詞、ヒント、全画面の focus 表示
   - 「そのほかの設定」(複数選択): 言語、ログの保持、更新チャンネル
   - 「プライバシー」(複数選択): アンケートの停止、フィードバックの無効化、エラー報告の停止、権限確認スキップの禁止
   - 「Git」(複数選択): 署名、.gitignore

   選択肢の説明は、表の「選択肢の説明」を使う。設定済みの項目には、「設定済み」(managed-settings.json にあるときは「managed で設定済み」)と添える。
4. **選ばれた項目を、手順 1 で選ばれた進め方で、順に対応する。** 項目ごとに、「詳細」のファイルを読んでから行う。
   - **自動**: 各項目の「推奨値」で進める。推奨値がない値(言語)だけ、選択肢で聞く。
   - **1 項目ずつ**: 変更の前に、現状と、変更の差分を見せ、選択肢(「適用する」「飛ばす」)で了承を得る。
5. **最後に、変更した内容と、飛ばした項目を、まとめて伝える。**

## 守ること

- 既存の設定を、黙って上書きしない。すでに値があるものを変えるときは、自動のときでも、変更前の値を示して確認する。
- 設定ファイルへの書き込みは、選ばれた反映先だけに行う。ほかのキーを保ったまま、必要なキーだけを足す。ファイルがなければ、新しく作る。
