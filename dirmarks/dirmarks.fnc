#----------------------------------------------------------------
# dirmarks
#----------------------------------------------------------------
function _dirmarks() {
    [ -z "${DIRMARKS_DATA_DIR}" ] && {
        dirmarks="${HOME}/.local/share/dirmarks"
    } || dirmarks=${DIRMARKS_DATA_DIR}
    mkdir -p "${dirmarks}"

    case $1 in
        mark )
            pwd > "${dirmarks}/${2}${2}"
            echo 'markd!'
            return 0
            ;;
        jump )
            [ -f "${dirmarks}/${2}${2}" ] && {
                cd "$(cat "${dirmarks}/${2}${2}")"
            } || echo "not set."
            return 0
            ;;
    esac
}

function _cd_to_dirmarks() {
    local marked result
    marked=$(find "${DIRMARKS_DATA_DIR:-${HOME}/.local/share/dirmarks}" -type f -exec cat {} + 2>/dev/null)
    [ -z "${marked}" ] && { echo "not set."; return 0; }
    result=$(printf '%s\n' "${marked}" | fzf)
    [ -n "${result}" ] && cd "${result}"
}

alias mm='_dirmarks mark m'
alias nn='_dirmarks mark n'

alias m='_dirmarks jump m'
alias n='_dirmarks jump n'

alias marks='_cd_to_dirmarks'
