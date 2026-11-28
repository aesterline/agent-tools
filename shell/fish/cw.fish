function cw --description 'Claude Code in a new git worktree, in its own Rex tab'
    # Usage: cw [name] [claude args...]   e.g.  cw  |  cw auth-fix  |  cw '#1234'  |  cw auth-fix "fix the login redirect"
    set -l root (git rev-parse --show-toplevel 2>/dev/null)
    or begin; echo "cw: not in a git repository" >&2; return 1; end

    # Claude branches new worktrees from origin's default branch (worktree.baseRef "fresh"),
    # so refresh it first. Offline is not fatal: the worktree just starts from the last fetch.
    git -C $root fetch --quiet origin
    or echo "cw: git fetch failed; starting from the last fetched origin state" >&2

    set -l name
    set -l label claude
    if set -q argv[1]; and not string match -q -- '-*' $argv[1]
        set name $argv[1]
        set label $argv[1]
        set -e argv[1]
    end

    if set -q REX_BLOCK
        rex window new $label -c $root -- claude --worktree $name $argv
    else
        rex new (basename $root)-$label -c $root -- claude --worktree $name $argv
    end
end
