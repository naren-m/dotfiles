# General Aliases
if [ -f ~/.aliases ]; then
    source ~/.aliases
fi

# Aliases for work
if [ -f ~/.aliases_work ]; then
    source ~/.aliases_work
fi


# added by Anaconda3 5.2.0 installer
export PATH="/anaconda3/bin:$PATH"
. /anaconda3/etc/profile.d/conda.sh
ssh-add -l &> /dev/null
if [ "$?" == 2 ]; then
  test -r ~/.ssh-agent && \
    eval "$(<~/.ssh-agent)" > /dev/null

  ssh-add -l &> /dev/null
  if [ "$?" == 2 ]; then
    (umask 066; ssh-agent > ~/.ssh-agent)
    eval "$(< ~/.ssh-agent)" > /dev/null
    ssh-add
  fi
fi

### MANAGED BY RANCHER DESKTOP START (DO NOT EDIT)
export PATH="/Users/narenmudivarthy/.rd/bin:$PATH"
### MANAGED BY RANCHER DESKTOP END (DO NOT EDIT)

# Added by LM Studio CLI (lms)
export PATH="$PATH:/Users/narenmudivarthy/.lmstudio/bin"
# End of LM Studio CLI section

[ -f "$HOME/.local/bin/env" ] && . "$HOME/.local/bin/env"
