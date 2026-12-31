# アンケートの停止

設定の `env` に `CLAUDE_CODE_DISABLE_FEEDBACK_SURVEY` を入れて、品質改善のアンケート(「How is Claude doing this session?」)を、出さないようにする。

- **推奨値**: `"1"`。アンケートは、作業の途中に割り込むノイズになる。

  ```json
  "env": {
    "CLAUDE_CODE_DISABLE_FEEDBACK_SURVEY": "1"
  }
  ```
- `feedbackSurveyRate` を `0` にしても、出なくなる。ただし、環境変数のほうが確実なので、こちらを勧める。
- `env` の値は、フォルダを信頼(trust)した後から効く。
- **書き込み先**: 選ばれた反映先。`env` に、すでにある別のキーは、保つ。
- すでに値があって違うときは、変更前の値を示して確認する(自動のときも)。
