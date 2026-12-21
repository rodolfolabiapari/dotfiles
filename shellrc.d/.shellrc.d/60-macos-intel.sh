[[ "$(uname -s)" != Darwin || "$(uname -m)" != x86_64 ]] && return

# MacBook Pro Intel (host id macbook-pro): layout padrao e host file proprio.
export AGENT_DIR="$HOME/src/repos/home-repo"
export AGENT_CMD="${AGENT_CMD:-opencode}"
export OPENCODE_HOST_FILE="$HOME/src/repos/home-repo/hosts/macbook-pro.md"
export OPENCODE_PYTHON="/usr/local/bin/python3"
