#!/usr/bin/env bash

# Magical git log tree from https://stackoverflow.com/questions/1838873/visualizing-branch-topology-in-git/34467298#34467298
git config --global alias.lg "lg1"
git config --global alias.lg1 "lg1-specific --all"
git config --global alias.lg2 "lg2-specific --all"
git config --global alias.lg3 "lg3-specific --all"

git config --global alias.lg1-specific "log --graph --abbrev-commit --decorate --format=format:'%C(bold blue)%h%C(reset) - %C(bold green)(%ar)%C(reset) %C(white)%s%C(reset) %C(dim white)- %an%C(reset)%C(auto)%d%C(reset)'"
git config --global alias.lg2-specific "log --graph --abbrev-commit --decorate --format=format:'%C(bold blue)%h%C(reset) - %C(bold cyan)%aD%C(reset) %C(bold green)(%ar)%C(reset)%C(auto)%d%C(reset)%n''          %C(white)%s%C(reset) %C(dim white)- %an%C(reset)'"
git config --global alias.lg3-specific "log --graph --abbrev-commit --decorate --format=format:'%C(bold blue)%h%C(reset) - %C(bold cyan)%aD%C(reset) %C(bold green)(%ar)%C(reset) %C(bold cyan)(committed: %cD)%C(reset) %C(auto)%d%C(reset)%n''          %C(white)%s%C(reset)%n''          %C(dim white)- %an <%ae> %C(reset) %C(dim white)(committer: %cn <%ce>)%C(reset)'"
# Agent instructions and skills: https://github.com/ostrower/agents
# Private repo, so this needs a Codespaces user secret AGENTS_REPO_TOKEN
# (fine-grained PAT, read-only Contents on ostrower/agents). Skipped without it.
agents_dir="$HOME/agents"
if [ -z "${AGENTS_REPO_TOKEN:-}" ]; then
  echo "AGENTS_REPO_TOKEN not set; skipping ostrower/agents setup."
else
  auth="$(printf 'x-access-token:%s' "$AGENTS_REPO_TOKEN" | base64 | tr -d '\n')"
  if [ -d "$agents_dir/.git" ] || git -c http.extraHeader="Authorization: Basic $auth" clone --quiet https://github.com/ostrower/agents.git "$agents_dir"; then
    "$agents_dir/install.sh" || echo "ostrower/agents install.sh failed."
  else
    echo "Could not clone ostrower/agents; skipping."
  fi
fi
