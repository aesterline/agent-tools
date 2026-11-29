function cw --description 'Claude Code in a new git worktree, in the current terminal'
    # Usage: cw [name] [claude args...]   e.g.  cw  |  cw auth-fix  |  cw '#1234'  |  cw auth-fix "fix the login redirect"
    set -l root (git rev-parse --show-toplevel 2>/dev/null)
    or begin; echo "cw: not in a git repository" >&2; return 1; end

    # Claude branches new worktrees from origin's default branch (worktree.baseRef "fresh"),
    # so refresh it first. Offline is not fatal: the worktree just starts from the last fetch.
    git -C $root fetch --quiet origin
    or echo "cw: git fetch failed; starting from the last fetched origin state" >&2

    set -l name
    if set -q argv[1]; and not string match -q -- '-*' $argv[1]
        set name $argv[1]
        set -e argv[1]
    end

    # Run from the repo root, then return to where we started.
    pushd $root
    claude --worktree $name $argv
    set -l code $status
    popd
    return $code
end
