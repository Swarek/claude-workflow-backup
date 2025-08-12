# Snapshot file
# Unset all aliases to avoid conflicts with functions
unalias -a 2>/dev/null || true
# Functions
# Shell Options
setopt nohashdirs
setopt login
# Aliases
alias -- claude-normal='echo "{\"model\": \"opus\"}" > ~/.claude/settings.json && echo "Switched to normal Claude mode"'
alias -- claude-opus='claude --model opus'
alias -- claude-router='echo "{\"model\": \"openrouter\"}" > ~/.claude/settings.json && echo "Switched to OpenRouter mode"'
alias -- run-help=man
alias -- which-command=whence
# Check for rg availability
if ! command -v rg >/dev/null 2>&1; then
  alias rg='/Users/mathisblanc/.npm-global/lib/node_modules/\@anthropic-ai/claude-code/vendor/ripgrep/arm64-darwin/rg'
fi
export PATH=/opt/homebrew/opt/postgresql\@15/bin\:/Users/mathisblanc/.npm-global/bin\:/opt/homebrew/bin\:/opt/homebrew/sbin\:/usr/local/bin\:/System/Cryptexes/App/usr/bin\:/usr/bin\:/bin\:/usr/sbin\:/sbin\:/var/run/com.apple.security.cryptexd/codex.system/bootstrap/usr/local/bin\:/var/run/com.apple.security.cryptexd/codex.system/bootstrap/usr/bin\:/var/run/com.apple.security.cryptexd/codex.system/bootstrap/usr/appleinternal/bin\:/Library/Apple/usr/bin\:/opt/homebrew/opt/postgresql\@15/bin\:/Users/mathisblanc/.npm-global/bin\:/Users/mathisblanc/.local/bin
