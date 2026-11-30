
# uv
export PATH="/Users/migoyam/.local/bin:$PATH"

# Vite+ bin (https://viteplus.dev)
. "/Users/migoyam/.vite-plus/env"

# Agent shells (non-interactive): pass unmatched globs through, as bash does
[[ -o interactive ]] || setopt no_nomatch

# Keg-only libpq (psql, pg_isready): Homebrew doesn't link it into PATH
_mise="${commands[mise]:-/opt/homebrew/bin/mise}"
if [[ -x $_mise ]] && _libpq="$("$_mise" bootstrap packages where brew:libpq 2>/dev/null)"; then
  case ":$PATH:" in *":$_libpq/bin:"*) ;; *) export PATH="$_libpq/bin:$PATH" ;; esac
fi
unset _mise _libpq
