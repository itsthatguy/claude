# claude

A project template with Claude Code slash commands and just task runner integration for streamlined Git workflows.

## Features

This repository includes custom Claude Code slash commands that help automate Git workflows:

- **`/commit`** - Generate Conventional Commits 1.0.0 compliant commit messages
- **`/pr`** - Generate comprehensive pull request titles and descriptions
- **`/simple-pr`** - Generate concise PR descriptions for minor changes

## Usage

### Using just targets

The [justfile](justfile) provides convenient wrappers around the Claude commands with nice UX features like spinners and editor integration:

```bash
# Generate a commit message and open git commit editor
just commit

# Generate a commit with additional context
just commit "the project was lacking a meaningful readme"

# Generate a comprehensive PR description
just pr

# Generate a PR with specific context
just pr "this adds authentication support"

# Generate a simple PR for minor changes
just simple-pr

# Simple PR with context
just simple-pr "fixed typos in documentation"
```

### How it works

1. **just targets call Claude**: Each just target invokes `claude -p "/command args"` where the command corresponds to a file in [.claude/commands/](.claude/commands/)
2. **Arguments provide context**: Any arguments you pass are forwarded to Claude as additional context for generating better output
3. **Editors for review**: The `pr` and `simple-pr` targets open your editor (`$EDITOR` or vim) so you can review and adjust before creating the PR
4. **Direct git integration**: The `commit` target passes the generated message directly to `git commit -e` for final review

### Examples

```bash
# Commit with context about what changed
just commit "refactored the authentication middleware"

# PR with business context
just pr "implements the user dashboard requested in ticket-123"

# Simple PR with fix description
just simple-pr "fixes the race condition in the upload handler"
```

### Direct Claude usage

You can also use the Claude commands directly:

```bash
# Generate commit message
claude -p "/commit"

# Generate PR description
claude -p "/pr added new API endpoints"

# Generate simple PR
claude -p "/simple-pr fixed memory leak"
```

## Requirements

- [Claude Code CLI](https://claude.com/claude-code)
- [just](https://github.com/casey/just) command runner
- [gh](https://cli.github.com/) CLI (for PR creation)

## Setup

1. Clone this repository
2. Navigate to the repository directory
3. The `.claude/commands/` directory contains the slash command definitions
4. Run `just commit`, `just pr`, or `just simple-pr` as needed
