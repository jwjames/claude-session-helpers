# Claude Code session helpers: resume (cra) or fork (cfa) a session by ID,
# from anywhere, by auto-detecting its project directory.
#
# Opt-in to --dangerously-skip-permissions by setting CLAUDE_SKIP_PERMS=1
# in your shell. Default behavior is normal permission prompts.

# Resume a Claude session by auto-detecting its project directory from the session ID

# Usage: cra <session_id> [extra flags...]

function cra() {
if [ -z "$1" ]; then
echo "Usage: cra <session_id> [extra flags...]"
return 1
fi
local session_id="$1"
    local session_file
    session_file=$(find ~/.claude/projects -name "${session_id}.jsonl" -type f 2>/dev/null | head -1)
    if [ -z "$session_file" ]; then
echo "Session not found: $session_id"
        return 1
    fi
    local cwd
    cwd=$(python3 -c "
import sys, json
with open(sys.argv[1]) as f:
for line in f:
line = line.strip()
if not line:
continue
try:
d = json.loads(line)
except Exception:
continue
if d.get('cwd'):
print(d['cwd'])
break
" "$session_file" 2>/dev/null)
    if [ -z "$cwd" ] || [ ! -d "$cwd" ]; then
echo "Could not determine project directory for session $session_id"
        return 1
    fi
    local extra=()
    [ -n "$CLAUDE_SKIP_PERMS" ] && extra+=(--dangerously-skip-permissions)
    echo "Resuming in: $cwd"
    cd "$cwd" && claude --resume "$session_id" "${extra[@]}" "${@:2}"
}

# Fork a Claude session by auto-detecting its project directory from the session ID

# Usage: cfa <session_id> [extra flags...]

function cfa() {
if [ -z "$1" ]; then
echo "Usage: cfa <session_id> [extra flags...]"
return 1
fi
local session_id="$1"
    local session_file
    session_file=$(find ~/.claude/projects -name "${session_id}.jsonl" -type f 2>/dev/null | head -1)
    if [ -z "$session_file" ]; then
echo "Session not found: $session_id"
        return 1
    fi
    local cwd
    cwd=$(python3 -c "
import sys, json
with open(sys.argv[1]) as f:
for line in f:
line = line.strip()
if not line:
continue
try:
d = json.loads(line)
except Exception:
continue
if d.get('cwd'):
print(d['cwd'])
break
" "$session_file" 2>/dev/null)
    if [ -z "$cwd" ] || [ ! -d "$cwd" ]; then
echo "Could not determine project directory for session $session_id"
        return 1
    fi
    local extra=()
    [ -n "$CLAUDE_SKIP_PERMS" ] && extra+=(--dangerously-skip-permissions)
    echo "Forking in: $cwd"
    cd "$cwd" && claude --resume "$session_id" --fork-session "${extra[@]}" "${@:2}"
}
