# mobot-skills

## Contents

Core workflow, principle, and repo setup skills live in spong/.

## Setup

- Computer dotfiles and agent config: run "./dotfiles/setup.sh" once. It sets up:
  - Dotfiles in "~" and loads "~/startup.sh" from "~/.bashrc"
  - "USER.AGENTS.md" and "spong/" skills across agent directories
  - PI extensions from "pi-stuff/pi-extensions" in "~/.pi/agent/extensions"
- Repo git hooks: run "./scripts/setup-githooks.sh" once after clone.
