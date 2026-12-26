#!/bin/sh
# リンク方法: ln -s "$(pwd)/claude/statusline.sh" ~/.claude/statusline.sh
# ~/.claude/settings.json に次を書く:
#   "statusLine": { "type": "command", "command": "~/.claude/statusline.sh" }
#
# Claude Code のステータスラインに、モデル名とコンテキストの使用量を出す。
# 例: Opus 5.5 · ctx 23% (46k/200k)
# Orca のペインで動いているときは、受け取った JSON を Orca のスクリプトにも渡す。

input=$(cat)

orca="$HOME/.orca/agent-hooks/claude-statusline.sh"
if [ -n "${ORCA_PANE_KEY-}${ORCA_AGENT_PANE-}" ] && [ -x "$orca" ]; then
  printf '%s' "$input" | /bin/sh "$orca" >/dev/null 2>&1 || :
fi

printf '%s' "$input" | jq -r '
  def k: if . >= 1000 then "\((. / 1000) | floor)k" else tostring end;
  (.model.display_name // "Claude") as $model
  | (.context_window // {}) as $cw
  | ($cw.context_window_size // 200000) as $size
  | ($cw.current_usage // null) as $u
  | (if $u then ($u.input_tokens // 0) + ($u.cache_creation_input_tokens // 0) + ($u.cache_read_input_tokens // 0) else null end) as $used
  | ($cw.used_percentage // (if $used then $used * 100 / $size else null end)) as $pct
  | if $pct == null then "\($model) · ctx -"
    else "\($model) · ctx \($pct | floor)%" + (if $used then " (\($used | k)/\($size | k))" else "" end)
    end
' 2>/dev/null || printf 'ctx -'
