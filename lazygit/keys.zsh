# From the root of a bare-repo worktree layout there is no work tree, so
# lazygit can't open there. Open it in the `main` worktree instead.
lg() {
  if [[ "$(git rev-parse --is-bare-repository 2>/dev/null)" == "true" ]]; then
    local root; root=$(git rev-parse --absolute-git-dir)/..
    lazygit -p "$root/main" "$@"
  else
    lazygit "$@"
  fi
}
