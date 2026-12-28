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
-- タブを開く / 閉じる
rex.bind("shift+cmd+t", "client.tab.new")
rex.bind("shift+cmd+w", "client.tab.close")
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

-- フローティングペインで command を一時的に開く（lazygit や nvim をさっと見るため）。
-- 今のペインのディレクトリで開く。command を省くとシェルを開く。
-- プログラムを終える（lazygit なら q）とペインも閉じる。
local function pane_dir(ctx)
  if not ctx.block_id then return nil end
  local ok, r = pcall(rex.call, "com.superlogical.terminal.pwd",
    { session_id = ctx.session_id, block_id = ctx.block_id })
  if not ok or type(r) ~= "table" or type(r.pwd) ~= "string" then return nil end
  -- pwd は file://ホスト名/パス の形で、パスはパーセントエンコードされている
  local path = r.pwd:gsub("^file://[^/]*", "")
  return (path:gsub("%%(%x%x)", function(h) return string.char(tonumber(h, 16)) end))
end

rex.action {
  name = "float",
  title = "Open in Floating Pane",
  args = { command = "string?" },
  run = function(ctx, args)
    local options = { cwd = pane_dir(ctx) }
    local label = "shell"
    if args.command and args.command ~= "" then
      options.command = {}
      for word in args.command:gmatch("%S+") do table.insert(options.command, word) end
      label = options.command[1]
    end
    return rex.call("session.new_layer", {
      session_id = ctx.session_id,
      bounds = { 0.05, 0.05, 0.9, 0.9 },
      focus = true,
      layout = { block = { flavor = "com.superlogical.terminal.shell", label = label, options = options } },
    })
  end,
}

-- 浮いたシェル。nvim や csv のビューアはここから開く
rex.bind("ctrl+cmd+t", "float")
rex.bind("ctrl+cmd+g", "float", { command = "lazygit" })
-- 浮いたペインを隠す（New Floating Pane / Float Pane はパレットから）
rex.bind("ctrl+cmd+m", "pane.minimize_floating")
