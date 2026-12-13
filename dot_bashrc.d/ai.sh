#!/usr/bin/env sh

# ai-create: create a git worktree for a feature and start pi in it
# - Takes the feature name as the first argument
# - Creates a worktree in ~/Code/worktrees/<current-dir-name>/<feature-name>
# - Fails if that directory already exists
# - CDs into the worktree and runs pi
ai-create() {
	local feature="$1"

	if [[ -z "$feature" ]]; then
		echo "usage: ai-create <feature-name>" >&2
		return 1
	fi

	local repo
	repo="$(basename "$PWD")"
	local dest="$HOME/Code/worktrees/$repo-$feature"

	if [[ -e "$dest" ]]; then
		echo "ai-create: $dest already exists" >&2
		return 1
	fi

	git worktree add "$dest" -b "ssimonsen/$feature" || return 1

	cd "$dest" || return 1
	echo -ne "\033]0;AI ${feature}\007"
	nvim
}

# ai-destroy: remove the current worktree and cd back into the main worktree
ai-destroy() {
	local top
	top="$(git rev-parse --show-toplevel 2>/dev/null)" || {
		echo "ai-destroy: not inside a git repository" >&2
		return 1
	}

	# First entry in `git worktree list` is always the main worktree
	local main
	main="$(git worktree list --porcelain | sed -n 's/^worktree //p' | head -n 1)"

	if [[ -z "$main" ]]; then
		echo "ai-destroy: could not determine the main worktree" >&2
		return 1
	fi

	if [[ "$top" == "$main" ]]; then
		echo "ai-destroy: $PWD is the main worktree, refusing to remove it" >&2
		return 1
	fi

	git worktree remove "$top" || return 1

	cd "$main" || return 1
	echo "ai-destroy: removed worktree, now in $main"
}

