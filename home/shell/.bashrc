# .bashrc

# Source global definitions
if [ -f /etc/bashrc ]; then
  . /etc/bashrc
fi

# User specific environment
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
  PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi
export PATH

# Uncomment the following line if you don't like systemctl's auto-paging feature:
# export SYSTEMD_PAGER=

# User specific aliases and functions
if [ -d ~/.bashrc.d ]; then
  for rc in ~/.bashrc.d/*; do
    if [ -f "$rc" ]; then
      . "$rc"
    fi
  done
fi
unset rc
alias qdbus="qdbus6"
alias ks="kitten ssh"
alias leet="cd ~/Documents/neet-leetcode/sol"
alias lcc="git add . && git commit -m \"solution: update practice\" && git push origin main" # [L]eet[Code [C]ommit

alias ts="tailscale"
alias bwifi="nmcli device wifi connect Blake’s\ iPhone password a19r29dgoyym"

alias mirror="uxplay -n \"brob\""

alias view="xdg-open"
alias windows="cd ~/win-con && docker compose up -d && firefox http://localhost:8006" # run docurr/windows

# EHC commands
alias arm="cd ~/Documents/ehc/robotic-arm/"
alias rdir="cd ~/Documents/ehc/rover/" # navigate to rover directory
alias rsource="ros2_source.sh"         # run the rover source ros2 source script
alias vsdock="~/vsdock.sh"             # launch a vscode + Docker envioronment for the given project
alias termdock="~/termdock.sh"

# ai + mcp commands
alias mcp="cd ~/curious-ai/src/ && source .venv/bin/activate"
alias mcp-clear="~/curious-ai/clear.sh"

alias neuro="cd ~/neuro-ant/ && source .venv/bin/activate"

# uw cse alias
# attu
alias attu="ks -i ~/.ssh/id_ed25519 blaker1@attu.cs.washington.edu"
alias attu1="ks -i ~/.ssh/id_ed25519 blaker1@attu1.cs.washington.edu"
alias attu2="ks -i ~/.ssh/id_ed25519 blaker1@attu2.cs.washington.edu"
alias attu3="ks -i ~/.ssh/id_ed25519 blaker1@attu3.cs.washington.edu"
alias attu4="ks -i ~/.ssh/id_ed25519 blaker1@attu4.cs.washington.edu"
alias attu5="ks -i ~/.ssh/id_ed25519 blaker1@attu5.cs.washington.edu"
alias attu6="ks -i ~/.ssh/id_ed25519 blaker1@attu6.cs.washington.edu"
alias attu7="ks -i ~/.ssh/id_ed25519 blaker1@attu6.cs.washington.edu"
alias attu8="ks -i ~/.ssh/id_ed25519 blaker1@attu8.cs.washington.edu"
alias attu9="ks -i ~/.ssh/id_ed25519 blaker1@attu9.cs.washington.edu"

# 333 alias
alias val="valgrind --leak-check=full"

# ds alias
alias poke="cd ~/Documents/proj/pokeplatinum/"
alias ds="flatpak run net.kuribo64.melonDS"
