export ZSH="$HOME/.oh-my-zsh"

export EDITOR="vim"

# cmux / Ghostty から ssh したときの xterm-ghostty エラー対策
# （接続先に Ghostty の terminfo がないと clear・top・vim などが動かないため、どこにでもある xterm-256color を名乗る）
if [[ "$TERM_PROGRAM" == "ghostty" ]]; then
  export TERM=xterm-256color
fi

ZSH_THEME="eastwood"

plugins=(
  git
  you-should-use
  docker
  docker-compose
)

# リポジトリへ移動だけする
function ghq-cd() {
  local dir
  dir=$(ghq list -p | fzf --prompt='cd > ' --query "$LBUFFER") || return
  BUFFER="cd ${dir}"
  zle accept-line
}
zle -N ghq-cd
bindkey '^g' ghq-cd

source $ZSH/oh-my-zsh.sh

# プロンプトのパスは今いるディレクトリの名前だけにする（eastwood はフルパスを出すため上書きする）
PROMPT='$(git_custom_status)%{$fg[cyan]%}[%1~]%{$reset_color%}%B$%b '
# 右端の rbenv のバージョン表示（eastwood が出す）を消す
unset RPS1
# タブ・ウィンドウのタイトルも今いるディレクトリの名前だけにする（oh-my-zsh の標準はユーザー名@ホスト名:フルパス）
ZSH_THEME_TERM_TAB_TITLE_IDLE="%1~"
ZSH_THEME_TERM_TITLE_IDLE="%1~"


. "$HOME/.local/bin/env"
export NODE_PATH="$(npm root -g)"

eval "$(rbenv init - zsh)"

# コマンド履歴を１万行保存する
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt hist_ignore_dups  # 同じコマンドを履歴に残さない
setopt share_history     # 同時に起動したzshで履歴を共有する

