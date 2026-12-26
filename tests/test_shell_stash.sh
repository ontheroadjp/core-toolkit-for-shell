#!/bin/bash
# Behaviour tests for popping from shell-stash/shell-stash.sh.
#
# Every case gets its own stash and working directory under a temporary directory, with a
# fake fzf first in PATH, so the caller's stash is neither read nor written.
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT

mkdir -p "$work/bin"
# Picks the first offered line containing $FZF_PICK; an empty value acts as a cancel.
cat > "$work/bin/fzf" <<'EOF'
#!/bin/sh
offered="$(cat)"
[ -n "$FZF_PICK" ] || exit 130
printf '%s\n' "$offered" | grep -F -- "$FZF_PICK" | head -n 1
EOF
chmod +x "$work/bin/fzf"

failures=0

# run_case <name> <fzf pick> <expected files> <shell-stash arguments>...
# The files left in the case directory show what moved; the output wording is not checked.
run_case() {
    local name=$1 pick=$2 expected=$3 home actual
    shift 3
    home="$(mktemp -d "$work/home.XXXXXX")"
    mkdir -p "$home/data/stash" "$home/cwd"
    if [ "$name" != 'an empty stash moves nothing' ]; then
        touch "$home/data/stash/a" "$home/data/stash/b c"
    fi
    touch "$home/data/outside"
    (cd "$home/cwd" && env HOME="$home" SHELL_STASH_DATA_DIR="$home/data/stash" FZF_PICK="$pick" \
        PATH="$work/bin:$PATH" timeout 10 bash "$repo_root/shell-stash/shell-stash.sh" "$@") \
        </dev/null >"$home/output" 2>&1 || true
    actual="$(cd "$home" && find . -mindepth 2 ! -path './cwd/data' | sed 's|^\./||' | LC_ALL=C sort | paste -sd '|')"
    if [ "$actual" = "$expected" ]; then
        echo "ok   - $name"
    else
        printf 'FAIL - %s\n  expected: %s\n  actual:   %s\n  output:   %s\n' \
            "$name" "$expected" "$actual" "$(cat "$home/output")"
        failures=$((failures + 1))
    fi
}

unchanged='data/outside|data/stash|data/stash/a|data/stash/b c'

run_case 'pop by name' '' 'cwd/a|data/outside|data/stash|data/stash/b c' p a
run_case 'pop by selection' 'b c' 'cwd/b c|data/outside|data/stash|data/stash/a' p
run_case 'copy by selection keeps the entry' 'a' "cwd/a|$unchanged" -c p
run_case 'a cancelled pop moves nothing' '' "$unchanged" p
run_case 'a cancelled copy copies nothing' '' "$unchanged" -c p
run_case 'an empty name with a cancel moves nothing' '' "$unchanged" p ''
run_case 'an empty stash moves nothing' '' 'data/outside|data/stash' p
run_case 'the stash directory itself cannot be popped' '' "$unchanged" p /
run_case 'the stash directory cannot be popped through its parent' '' "$unchanged" p ../stash
run_case 'a parent of the stash cannot be popped' '' "$unchanged" p ../../data
run_case 'a file outside the stash cannot be popped' '' "$unchanged" p ../outside

[ "$failures" -eq 0 ] || { echo "$failures case(s) failed"; exit 1; }
