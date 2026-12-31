# 権限確認スキップの禁止

設定の `permissions.disableBypassPermissionsMode` を `"disable"` にして、`bypassPermissions` モード(権限確認をすべて飛ばすモード)に入れないようにする。`--dangerously-skip-permissions` を付けて起動しても、別の権限モードで開く。エージェント定義の `permissionMode: bypassPermissions` も、無視される。

- **推奨値**: `"disable"`。確認なしで操作が進む事故を防ぐ。

  ```json
  "permissions": {
    "disableBypassPermissionsMode": "disable"
  }
  ```
- どのファイルに書いても効く。ただし、プロジェクトやローカルの設定は、自分で消せるので、組織として強制するものではなく、事故を防ぐための設定になる。
- **書き込み先**: 選ばれた反映先。`permissions` に、すでにある別のキーは、保つ。
- すでに値があって違うときは、変更前の値を示して確認する(自動のときも)。
