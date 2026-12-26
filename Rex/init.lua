-- リンク方法: Rex/ ディレクトリごと ~/.config/rex にリンクして使う。
--   ln -s ~/workspace/github.com/HERUESTA/dotfiles/Rex ~/.config/rex

-- Migrated from WezTerm (~/.config/wezterm/keybinds.lua) and kitty (~/.config/kitty/kitty.conf).
-- Keys identical to Rex defaults are not repeated here.
-- cmd+d / cmd+w: Ghostty-standard behaviour (split right / close pane) = Rex default, by the user's choice.

-- コマンドパレットを開く
rex.bind("shift+cmd+p", "client.palette.toggle")
-- セッション（cmux のワークスペース）を切り替える。cmux の既定 nextSidebarTab / prevSidebarTab と同じキー
rex.bind("ctrl+cmd+]", "session.next")
rex.bind("ctrl+cmd+[", "session.previous")
-- WezTerm keybinds.lua:25 SplitVertical
rex.bind("shift+cmd+i", "pane.split", { direction = "down" })
-- WezTerm keybinds.lua:49 SendKey "\n" (LF, the byte ctrl+j sends)
rex.bind("shift+enter", "pane.send_key", { key = "ctrl+j" })
-- cmd+enter は ctrl+enter を送る。シェルでは Enter と同じに動き、
-- Claude Code では送信になる（~/.claude/keybindings.json で Enter を改行、ctrl+enter を送信にしている）
rex.bind("cmd+enter", "pane.send_key", { key = "ctrl+enter" })
-- WezTerm keybinds.lua:55 SendKey Home
rex.bind("cmd+left", "pane.send_key", { key = "home" })
-- WezTerm keybinds.lua:61 SendKey End
rex.bind("cmd+right", "pane.send_key", { key = "end" })
