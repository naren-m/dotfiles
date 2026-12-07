# zmodload zsh/zprof
# Path to your oh-my-zsh installation.
export ZSH=~/.oh-my-zsh

# Keep accidental parent env from disabling prompt/tool colors.
unset NO_COLOR

# Perl on this host warns on inherited C.UTF-8; use generated locale.
unset LC_ALL LC_CTYPE
export LANG=en_US.UTF-8

# Set name of the theme to load.
# Look in ~/.oh-my-zsh/themes/
# Optionally, if you set this to 'random', it'll load a random theme each
# time that oh-my-zsh is loaded.
# ZSH_THEME="robbyrussell"
# dogenpunk    -> with OM
# miloshadzic  -> ~|⇒
# jonathan     -> line and time
# jbergantine  -> "➜  <DIR>"
# wuffers      -> "{} <DIR>"
# cloud        -> "☁  <DIR>"
ZSH_THEME=powerlevel10k/powerlevel10k

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion. Case
# sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment the following line to disable bi-weekly auto-update checks.
# DISABLE_AUTO_UPDATE="true"

# Uncomment the following line to change how often to auto-update (in days).
# export UPDATE_ZSH_DAYS=13

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
COMPLETION_WAITING_DOTS="true"
ZSH_DISABLE_COMPFIX="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# The optional three formats: "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
HIST_STAMPS="mm/dd/yyyy"

HISTSIZE=1000000
SAVEHIST=1000000
HISTFILE=~/.zsh_history

setopt HIST_EXPIRE_DUPS_FIRST
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_FIND_NO_DUPS
setopt HIST_SAVE_NO_DUPS
setopt HIST_BEEP
setopt SHARE_HISTORY
setopt EXTENDED_HISTORY

# Which plugins would you like to load? (plugins can be found in ~/.oh-my-zsh/plugins/*)
# Custom plugins may be added to ~/.oh-my-zsh/custom/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.

# zsh-autosuggestions not working on centos 6.0
plugins=(git zsh-syntax-highlighting zsh-autosuggestions tmux fzf-tab kubectl )

# User configuration

# export PATH="/usr/bin:/bin:/usr/sbin:/sbin:$PATH"
# export MANPATH="/usr/local/man:$MANPATH"

source $ZSH/oh-my-zsh.sh

# NOTE: oh-my-zsh already runs `compinit` against
# ~/.zcompdump-${SHORT_HOST}-${ZSH_VERSION}. Calling `compinit` again here
# (without -d) makes it read the default ~/.zcompdump, which can drift out
# of sync and causes `compinit:482: bad math expression` on every shell
# start when the dump's header line is missing/corrupt.

# ssh
# export SSH_KEY_PATH="~/.ssh/dsa_id"

# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
#
# Example aliases
alias zshconfig="vi ~/.zshrc"
alias ohmyzsh="vi ~/$ZSH/.oh-my-zsh.sh"

# For syntax highlighting.
# source ~/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# zsh: Place this in .zshrc after "source /Users/georgen/.iterm2_shell_integration.zsh".
setbadge() {
    printf "\e]1337;SetBadgeFormat=%s\a" $(echo -n $1 | base64)
}

# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi
# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# Set up Homebrew/Linuxbrew environment (must be before aliases that depend on brew-installed tools)
# Prefix differs per platform: /opt/homebrew (Apple Silicon), /usr/local
# (Intel mac), /home/linuxbrew/.linuxbrew (stock Linuxbrew), and the custom
# /data/hdd prefix on the work box. Take the first one that exists so a single
# zshrc stays correct on all of them instead of erroring on every shell start.
for __brew in /opt/homebrew/bin/brew /usr/local/bin/brew \
              /home/linuxbrew/.linuxbrew/bin/brew \
              /data/hdd/linuxbrew/.linuxbrew/bin/brew; do
    if [ -x "$__brew" ]; then
        eval "$("$__brew" shellenv)"
        break
    fi
done
unset __brew

source ~/.aliases

# History search functions. ~/.aliases defines `h` as an alias, which would
# shadow a function defined earlier, so redefine after sourcing it.
unalias h 2>/dev/null
h() { if [ -z "$1"  ]; then history; else history | grep "$@"; fi  }
hg() { history | fzf  }

# Removed `alias python=$(which python3)` so an activated venv's
# `python` binary takes precedence on PATH instead of being shadowed.
# Set python virtual env
#
# export VIRTUALENVWRAPPER_PYTHON=$(which python3)
# . /usr/local/bin/virtualenvwrapper.sh


fixZsh() {
	for f in $(compaudit)
	do 
		sudo chown -R $(whoami):staff $f
		sudo chmod -R 755 $f
	done
}


# Platform-specific aliases are now handled via conditional loading in ~/.aliases

# Added by LM Studio CLI (lms)
export PATH="$PATH:/Users/narenmudivarthy/.lmstudio/bin"
# End of LM Studio CLI section

# Added by Antigravity
export PATH="/Users/narenmudivarthy/.antigravity/antigravity/bin:$PATH"
export OLLAMA_HOST=0.0.0.0:11434

# bun completions
[ -s "/Users/narenmudivarthy/.bun/_bun" ] && source "/Users/narenmudivarthy/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# Cursor Agent CLI
export PATH="$HOME/.local/bin:$PATH"

# headroom proxy + token-saving wrappers (codex/cursor agent)
[ -f ~/.token_savers ] && source ~/.token_savers

# Added by Windsurf
export PATH="/Users/nmudivar/.codeium/windsurf/bin:$PATH"
export PATH="/opt/homebrew/opt/openjdk@11/bin:$PATH"
export PATH="/opt/homebrew/opt/util-linux/bin:$PATH"
export PATH="/opt/homebrew/opt/util-linux/sbin:$PATH"
export PATH="$PATH:/Users/nmudivar/Projects/work/llm/bin"

[ -f "$HOME/.local/bin/env" ] && . "$HOME/.local/bin/env"
