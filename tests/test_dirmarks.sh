#!/bin/bash
# Behaviour tests for dirmarks/dirmarks.fnc.
#
# Usage: tests/test_dirmarks.sh <shell>...    e.g. tests/test_dirmarks.sh zsh
#
# Each shell sources the file under a throwaway HOME, with a fake fzf first in PATH, so
# neither the caller's marks nor their shell configuration is read or written.
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT

[ $# -gt 0 ] || { echo "Usage: $(basename "$0") <shell>..." >&2; exit 2; }

mkdir -p "$work/bin"
# Picks the first offered line containing $FZF_PICK; an empty value acts as a cancel.
cat > "$work/bin/fzf" <<'EOF'
#!/bin/sh
[ -n "$FZF_PICK" ] || exit 130
grep -F -- "$FZF_PICK" | head -n 1
EOF
chmod +x "$work/bin/fzf"

failures=0

# run_case <shell> <name> <expected output>; the shell code comes from stdin.
# The code is a script file because aliases only expand on lines read after their definition.
run_case() {
    local shell=$1 name=$2 expected=$3 home actual
    local -a command
    case "$shell" in
        zsh)  command=(zsh -f) ;;
        bash) command=(bash --noprofile --norc -O expand_aliases) ;;
        *)    echo "unsupported shell: $shell" >&2; exit 2 ;;
    esac
    home="$(mktemp -d "$work/home.XXXXXX")"
    mkdir -p "$home/plain" "$home/with space"
    {
        printf '. "%s/dirmarks/dirmarks.fnc" || exit 1\n' "$repo_root"
        cat
    } > "$home/case"
    actual="$(cd "$home" && env -i HOME="$home" PATH="$work/bin:$PATH" \
        timeout 3 "${command[@]}" "$home/case" </dev/null 2>&1)" || actual+=" [exit $?]"
    actual="${actual//"$home"/HOME}"
    if [ "$actual" = "$expected" ]; then
        echo "ok   - $shell: $name"
    else
        printf 'FAIL - %s: %s\n  expected: %s\n  actual:   %s\n' "$shell" "$name" "$expected" "$actual"
        failures=$((failures + 1))
    fi
}

for shell in "$@"; do
    run_case "$shell" 'm and n jump to their own marks' $'markd!\nmarkd!\nHOME/plain\nHOME' <<'EOF'
cd "$HOME/plain"
mm
cd "$HOME"
nn
cd /
m
pwd
n
pwd
EOF
    run_case "$shell" 'an unset mark is reported and does not move' $'not set.\n/' <<'EOF'
cd /
m
pwd
EOF
    run_case "$shell" 'DIRMARKS_DATA_DIR overrides the data directory' $'markd!\nHOME/plain' <<'EOF'
export DIRMARKS_DATA_DIR="$HOME/data"
cd "$HOME/plain"
mm
cat "$HOME/data/mm"
EOF
    run_case "$shell" 'marks jumps to the selected directory' $'markd!\nmarkd!\nHOME/plain' <<'EOF'
cd "$HOME/plain"
mm
cd "$HOME/with space"
nn
cd /
export FZF_PICK=plain
marks
pwd
EOF
    run_case "$shell" 'marks handles a path containing a space' $'markd!\nHOME/with space' <<'EOF'
cd "$HOME/with space"
mm
cd /
export FZF_PICK=space
marks
pwd
EOF
    run_case "$shell" 'm and n handle paths containing a space' $'markd!\nmarkd!\nHOME/with space\nHOME/plain' <<'EOF'
cd "$HOME/with space"
mm
cd "$HOME/plain"
nn
cd /
m
pwd
n
pwd
EOF
    run_case "$shell" 'a data directory containing a space works' $'markd!\nHOME/plain\nHOME/plain' <<'EOF'
export DIRMARKS_DATA_DIR="$HOME/with space/data"
cd "$HOME/plain"
mm
cd /
m
pwd
cd /
export FZF_PICK=plain
marks
pwd
EOF
    # Standard input stays open without data here, so waiting for input ends in a timeout.
    run_case "$shell" 'marks without any mark is reported and does not wait' $'not set.\n/' <<'EOF'
cd /
exec < <(sleep 5 2>/dev/null)
marks
pwd
EOF
    run_case "$shell" 'a cancelled marks does not move' $'markd!\n/' <<'EOF'
cd "$HOME/plain"
mm
cd /
marks
pwd
EOF
done

[ "$failures" -eq 0 ] || { echo "$failures case(s) failed"; exit 1; }
