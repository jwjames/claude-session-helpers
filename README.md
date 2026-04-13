# claude-session-helpers

Resume or fork any Claude Code session by session ID, from anywhere. Two small zsh/bash functions that look up where the session lives and `cd` there for you before invoking `claude --resume`.

## The functions

- `cra <session-id>` → resume the session in its original project directory
- `cfa <session-id>` → fork the session (runs `claude --resume --fork-session`) in its original project directory

Both accept extra flags after the session ID, which are passed straight through to `claude`.

## Install

```bash
git clone https://github.com/jwjames/claude-session-helpers.git ~/claude-session-helpers
```

Then source the file from your shell config (`~/.zshrc` or `~/.bashrc`):

```bash
source ~/claude-session-helpers/claude-session-helpers.sh
```

Reload your shell (`exec zsh`) and you're set.

## Usage

```bash
# Resume
cra 73f2b2b4-10cb-4f89-b45f-618b84769d67
# > Resuming in: /Users/you/some/project
# > (claude session resumes)

# Fork
cfa 73f2b2b4-10cb-4f89-b45f-618b84769d67
# > Forking in: /Users/you/some/project

# Pass-through flags still work
cra 73f2b2b4-10cb-4f89-b45f-618b84769d67 --model sonnet
```

Grab a session ID from `~/.claude/projects/<project-slug>/<session-id>.jsonl`, or from Claude Code's own session picker.

## Optional: skip permission prompts

If you want every invocation to pass `--dangerously-skip-permissions`, set this once in your shell config:

```bash
export CLAUDE_SKIP_PERMS=1
```

Default is off. Name is loud on purpose: the flag bypasses Claude Code's tool-permission prompts, so only turn it on if you understand that.

## How it works

Claude Code stores every session as a JSONL file under `~/.claude/projects/`. Each line has a `cwd` field pointing to the project directory. `cra`/`cfa` locate the file by session ID, read the first `cwd` they find, `cd` there, and hand off to the `claude` CLI.

## Requirements

- `claude` (Claude Code CLI) on your `$PATH`
- `python3` (used to parse the JSONL; macOS and most Linux distros ship it)
- zsh or bash

## License

MIT. See [LICENSE](LICENSE).
