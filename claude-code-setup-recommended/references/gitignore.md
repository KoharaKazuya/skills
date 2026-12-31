# .gitignore

プロジェクトのルートの `.gitignore` に、Claude Code の個人用ファイル(バージョン管理の対象外にするもの)を足す。

- **書き込み先**: ルートの `.gitignore`(`.claude/settings.json` ではない)。
- **推奨値**: 下の内容。
- `.gitignore` がなければ、下の内容で新しく作る。
- すでにあるときは、**上書きも並べ替えもしない。** 足りない行だけを、末尾に、見出しコメントごと追記する。すでにある行は、重ねて足さない。追記する行は、変更前に見せて確認する(自動のときも)。
- OS、エディター、クレデンシャル、依存、ログなど、Claude Code と関係のない項目は、ここには含めない。

```gitignore
# Claude Code(個人用の設定と状態。共有する .claude/settings.json、.claude/skills/ は対象にする)
.claude/settings.local.json
CLAUDE.local.md
.claude/worktrees/
```

| 項目 | 何のファイルか |
| --- | --- |
| `.claude/settings.local.json` | 個人用の設定。権限確認で「今後は確認しない」を選ぶと、Claude Code が書き込む |
| `CLAUDE.local.md` | 個人用の指示ファイル |
| `.claude/worktrees/` | Claude Code の worktree 機能が作る作業フォルダ |

## 注意

- `.claude/` 全体を無視しない。`.claude/settings.json`、`.claude/skills/`、`.claude/agents/`、`.mcp.json` は、チームで共有するために、バージョン管理の対象にする。
- すでに追跡されているファイル(`.claude/settings.local.json`、`CLAUDE.local.md`)は、`.gitignore` に書いても、対象外にならない。該当するファイルがすでにコミットされていないか確かめ、あれば、人間に伝える(`git rm --cached` は、人間の了承なしに実行しない)。
