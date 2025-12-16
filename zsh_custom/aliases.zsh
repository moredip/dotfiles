# show/hide OS X desktop
alias hide_desktop="defaults write com.apple.finder CreateDesktop -bool false && killall Finder"
alias show_desktop="defaults write com.apple.finder CreateDesktop -bool true && killall Finder"

# Git
alias g="git status"
alias ga="git add"
alias gd="git diff"
alias gdm='git diff $(git merge-base HEAD ${1-master})' # show changes that are on this branch but not on the other branch (defaulting to master)
alias gdc="git diff --cached"
alias gp="git pull --ff-only" 
alias gpr="git pull --rebase" 
alias gmo='git fetch && git merge origin/main'
alias gc="git commit -v"
alias gs="git stash"
alias gsp="git stash pop"
alias gl="git l --all"
alias gsr="git svn rebase"
alias gitka='gitk --all &'
alias gitxa='gitx --all'

# courtesy https://stackoverflow.com/a/69905091/53529
alias gr='f() { git reflog | grep checkout | cut -d " " -f 8 | uniq | head ${1} | cat -n };f'
alias gg='fn() { gr -${1} | tail -1 | cut -f 2 | xargs git checkout  }; fn'


# Docker
alias d='docker'
alias dc='docker-compose' # Yes, this masks the `dc` calculator utility. No, I've never ever used it.

# RVM
alias rvmi='rvm info'
alias ru='rvm use $1'

# Bundle
alias be='bundle exec'

# JVM
alias java8='export JAVA_HOME=$(/usr/libexec/java_home -v 1.8)'

# General
alias q='e'
alias e='exit'
alias c='clear'
alias ..="cd .."
alias ...="cd ../.."
alias ....="cd ../../.."
alias ,="cd -"
alias hisg='history | grep $1'
alias psg='ps ax | grep $1'
alias duh='du -h --max-depth 2 $1'
alias fthis='find . -not -type d | xargs grep --color=auto -i'
alias ffile='find . -name'
alias ppxml='pbpaste | xmllint --format - | pbcopy'
alias ppjson='pbpaste | python -mjson.tool | pbcopy'
alias edit='$EDITOR'

alias ec='emacsclient -nc $1'

# CircleCI
cipipe() {
  local remote_url=$(git config --get remote.origin.url 2>/dev/null)

  if [ -z "$remote_url" ]; then
    echo "Error: Not in a git repository or no remote origin found"
    return 1
  fi

  local org_repo=$(echo "$remote_url" | sed -E 's#.*[:/]([^/]+/[^/]+)\.git.*#\1#')

  if [ -z "$org_repo" ]; then
    echo "Error: Could not parse GitHub org/repo from: $remote_url"
    return 1
  fi

  local url="https://app.circleci.com/pipelines/github/$org_repo"
  echo "Opening: $url"
  open "$url"
}
