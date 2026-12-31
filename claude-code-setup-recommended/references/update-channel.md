# 更新チャンネル

設定の `autoUpdatesChannel` を `stable` にして、自動更新を stable チャンネルにする。

- **推奨値**: `"stable"`。安定して使うために、Claude Code の不具合に巻き込まれにくくする。

  ```json
  "autoUpdatesChannel": "stable"
  ```
- **書き込み先**: 選ばれた反映先。
- すでに値があって違うときは、変更前の値を示して確認する(自動のときも)。
