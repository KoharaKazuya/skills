# ステータスライン

Git のブランチ(未コミットの変更があれば `*`)、モデル名と推論の強さ、コンテキストの使用率、レートリミット(5 時間と 7 日)の使用率と残り時間を、1 行で表示する。

1. このスキルの `scripts/statusline.sh` を、`.claude/statusline.sh` に複写する。すでにあって内容が違うときは、上書きせず、差分を見せて確認する(自動のときも)。
2. 選ばれた反映先に、次を設定する。すでに `statusLine` があるときは、変更前の値を示して確認する(自動のときも)。

   ```json
   "statusLine": { "type": "command", "command": "bash \"$CLAUDE_PROJECT_DIR\"/.claude/statusline.sh", "refreshInterval": 60 }
   ```

- **推奨値**: 上のとおり(選択肢で聞くことは、ない)。
- `statusline.sh` が使うのは、bash、jq、git だけ。
