[[ "$(uname -s)" != Linux ]] && return

# Desktop Linux continua no layout antigo; o host file fica em ~/src/home-repo.
export OPENCODE_HOST_FILE="$HOME/src/home-repo/hosts/desktop.md"
export OPENCODE_PYTHON="/usr/bin/python3"

