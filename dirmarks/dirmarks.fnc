#----------------------------------------------------------------
# dirmarks
#----------------------------------------------------------------
function _dirmarks() {
    [ -z $DIRMARKS_DATA_DIR ] && {
        dirmarks="${HOME}/.local/share/dirmarks"
    } || dirmarks=${DIRMARKS_DATA_DIR}
    mkdir -p ${dirmarks}

    case $1 in
        mark )
            pwd > ${dirmarks}/${2}${2}
            echo 'markd!'
            return 0
            ;;
        jump )
            [ -f ${dirmarks}/${2}${2} ] && {
                # cat ${dirmarks}/${2}${2}
                cd $(cat ${dirmarks}/${2}${2})
            } || echo "not set."
            return 0
            ;;
    esac
}

function _cd_to_dirmarks() {
    result=$(cat $(find ${DIRMARKS_DATA_DIR:-${HOME}/.local/share/dirmarks} -type f) | fzf)
    [ ! -z ${result} ] && { cd ${result} }
}

alias mm='_dirmarks mark m'
alias nn='_dirmarks mark n'

alias m='_dirmarks jump m'
alias n='_dirmarks jump n'

alias marks='_cd_to_dirmarks'
