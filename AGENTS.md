# AGENTS.md

個人の dotfiles。複数の PC で `git pull` して同じ設定を使う。

## 設定ファイル

- 各設定ファイルは、ツールが読む場所からこのリポジトリへのシンボリックリンクで使われている。リポジトリ内のファイルを編集すると、その PC の設定に即座に反映される。
- リンク方法は各ファイル先頭のコメントに書く。新しい設定ファイルを追加するときも同じようにコメントで残す。

## Claude Code の skill

skill は保管用に置くだけで、`~/.claude/skills/` へのシンボリックリンクは作らない。新しい skill は次の手順で作る。

1. `.claude/skills/<名前>/SKILL.md` を作る
2. README.md の「skill 一覧」に、その skill を追記する

## コミット

形式は `<絵文字> <type>: <件名>`。絵文字と type は `.claude/skills/commit-push/gitmoji.md` の「gitmoji 採用セット」から選ぶ。件名は日本語で、結果の形（「〜する」「〜を追加」）で書く。
