---
description: 変更を gitmoji 形式のメッセージでコミットし、push する
disable-model-invocation: true
argument-hint: [メッセージのヒントや、変えた理由（省略可）]
---

作業中の変更を1つのコミットにまとめて push する。メッセージは差分から作る。$ARGUMENTS があれば、メッセージの意図や「なぜ」として使う。

## Steps

1. **コミット範囲を決める**
   - `git status` と `git diff --staged` / `git diff` で変更を確かめる。
   - ステージ済みの変更があれば、それだけをコミットする。
   - 何もステージされていなければ、変更をすべて `git add` する。ただし秘密情報を含みそうなファイル（`.env`、`*.local.json`、鍵など）は入れず、残したことを伝える。
   - 変更が何もなく、push していないコミットもなければ、そう伝えて終える。

2. **メッセージを作る**
   - 形式: `<絵文字> <type>: <件名>`（例: `🔧 chore: toggleterm.nvimを導入する`）
   - 同じディレクトリの [gitmoji.md](gitmoji.md) から、まず type、次にその type の絵文字を選ぶ。迷ったら type の既定（各行の先頭）を使う。
   - 件名は日本語で、結果の形（「〜する」「〜を追加」）で書く。
   - 理由が差分から読み取れず、$ARGUMENTS にもなければ、作り足さない。件名だけでよい。
   - リポジトリの AGENTS.md / CLAUDE.md にコミット形式の決まりがあれば、そちらを優先する。

3. **コミットして push する**
   - 確認は取らず、HEREDOC で `git commit` する。
   - 続けて `git push` する。upstream がなければ `git push -u origin HEAD` にする。
   - push が拒否されたら（リモートが先に進んでいるなど）、強制 push はせずに原因を伝えて止まる。
   - 最後に `git log --oneline -1` と push の結果を示す。
