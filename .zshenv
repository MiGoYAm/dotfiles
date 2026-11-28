
# uv
export PATH="/Users/migoyam/.local/bin:$PATH"

# Vite+ bin (https://viteplus.dev)
. "/Users/migoyam/.vite-plus/env"

# Agent shells (non-interactive): pass unmatched globs through, as bash does
[[ -o interactive ]] || setopt no_nomatch
