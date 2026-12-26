# dotfiles
様々な設定ファイル詰め込み用

## セットアップ

設定ファイルは各ツールが読む場所へシンボリックリンクして使う。リンク方法は各ファイル先頭のコメントに書いてある（例: `nvim/site/plugin/filetypes.lua`）。

更新は `git pull` だけでよい（リンク先の実体が更新される）。

## Claude Code の skill

自作の skill を `.claude/skills/<名前>/` にディレクトリ単位で置いている。保管用で、`~/.claude/skills/` へのリンクはしない。

### skill を追加する

`.claude/skills/<名前>/SKILL.md` を作り、下の一覧に skill を足す。

### skill 一覧

| skill | 使うとき |
|---|---|
| [commit-push](.claude/skills/commit-push) | 変更をコミットして push するとき。`/commit-push` で、変更内容から [gitmoji](.claude/skills/commit-push/gitmoji.md) 形式のメッセージを作り、コミットして push する |
| [commit-diff](.claude/skills/commit-diff) | コミットごとの差分を見たいとき。`/commit-diff` で最新のコミットの差分を見せる。`/commit-diff 1つ前` のように日本語で前のコミットを、`/commit-diff 一覧` でコミットの一覧を見られる。一覧の番号やコミットIDでも指定できる |

## Claude Code のステータスライン

[claude/statusline.sh](claude/statusline.sh) で、モデル名とコンテキストの使用量（例: `Opus 5.5 · ctx 23% (46k/200k)`）を常に表示する。リンク方法と `~/.claude/settings.json` に書く内容はファイル先頭のコメントにある。Orca のペインでは、Orca のステータスライン連携もそのまま動く。

## cmux のサイドバー

カスタムサイドバーは `cmux/sidebars/` に置いている。`cmux/` ごと `~/.config/cmux` にリンクしているため、追加のリンクは不要で、`git pull` すれば cmux のサイドバー切り替えボタンの右クリックメニューに出る。ファイルを保存するとその場で再読み込みされる。

| サイドバー | 内容 |
|---|---|
| [gtd](cmux/sidebars/gtd.js) | ワークスペースを1タスクとして TODO・DOING に並べる。終わったタスクは残さず、ワークスペースごと閉じる。分類は description のタグ（`@todo` `@doing`）。カードをドラッグして別のセクションに落とすか、右クリックのメニューで振り分けられ（同じセクション内のドラッグは並べ替えになる）、振り分けたカードは状態にかかわらずそのセクションに残る（入力待ちは点の色と本文で分かる）。タグなしのカードは、エージェントが動いている・入力待ち・未読・レビュー中なら DOING（入力待ちが先頭）、それ以外は TODO に自動で置く。カードをダブルクリックするか、右クリックの「名前を変更」でタスク名を変えられる（空で確定すると自動の名前に戻る）。`cmux sidebar select gtd` で表示する。`.js` に対応していない cmux 用に同じ内容の `gtd.swift` も置いている（検索・絞り込み・ドラッグ・名前変更はなし）。両方あるときは cmux が `.js` を優先する |
