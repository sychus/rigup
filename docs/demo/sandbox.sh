# Sourced by the demo tapes (bash). Builds a throwaway machine in a temp folder so the
# recordings never show, or touch, your real Claude Code setup.
#
#   vhs docs/demo/demo.tape      # docs/images/demo.gif
#   vhs docs/demo/screens.tape   # docs/images/{list,search,changes}.png
#
# Run them from the repo root. macOS (`script -q /dev/null` keeps rigup on a TTY, so it
# prints in color; `sd` turns the temp path into ~).

export RIGUP_REPO="$PWD"
SANDBOX="$(mktemp -d)"
export HOME="$SANDBOX" CLAUDE_CONFIG_DIR="$SANDBOX/.claude" RIGUP_NO_UPDATE_NOTIFIER=1
unset RIGUP_CONFIG XDG_CONFIG_HOME XDG_CACHE_HOME XDG_DATA_HOME

# A local folder of skills, in git so `rigup changes` has history to read.
mkdir -p "$HOME/my-skills/commit-message" "$HOME/my-skills/pr-description"
cat > "$HOME/my-skills/commit-message/SKILL.md" <<'EOF'
---
name: commit-message
description: Write a Conventional Commits message from the staged diff. Use when the user asks to commit or to describe staged changes.
---
Read `git diff --staged`, pick the type (feat, fix, chore, docs, refactor, test) and write a one-line subject plus a short body.
EOF
cat > "$HOME/my-skills/pr-description/SKILL.md" <<'EOF'
---
name: pr-description
description: Draft a pull request description (what, why, how to test) from the branch diff. Use when opening a pull request.
---
Compare the branch with its base and write three sections: What, Why, How to test.
EOF
demo_git() { git -C "$HOME/my-skills" -c user.name=demo -c user.email=demo@example.com "$@"; }
demo_git init -q && demo_git add -A && demo_git commit -qm "feat: commit and PR skills"

# Later in the screens tape: a new skill and an updated one, for `rigup changes`.
demo_new_skill() {
  mkdir -p "$HOME/my-skills/changelog"
  cat > "$HOME/my-skills/changelog/SKILL.md" <<'EOF'
---
name: changelog
description: Turn the commits since the last tag into a CHANGELOG entry grouped by type. Use before a release.
---
Read `git log <last-tag>..HEAD`, group by Conventional Commits type and write the entry.
EOF
  echo "Keep the subject under 72 characters." >> "$HOME/my-skills/commit-message/SKILL.md"
  demo_git add -A && demo_git commit -qm "feat: changelog skill"
}

rigup() { script -q /dev/null node "$RIGUP_REPO/rigup.mjs" "$@" | sd -F "$HOME" "~"; }

export PS1='\[\e[35m\]❯\[\e[0m\] '
cd "$HOME" && clear
