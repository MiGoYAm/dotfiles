Always use Context7 when I need library/API documentation, code generation, setup or configuration steps without me having to explicitly ask.

Be brief. Work silently between tool calls; write to me in the final answer.

When delegating to a Codex model, use the Codex instance this thread runs on (`codex` → `codex`, `codex_personal` → `codex_personal`). From any other provider, use `codex_personal`.

## Polish

- Do not translate words taken from configuration, code, docs. 

  For example: "Znalazłem gotowe reguły poza Oxlint dla wymiarów obrazów, poziomów nagłówków, zoomu i ograniczania ruchu w CSS."
  *ograniczania ruchu w CSS* -> "`prefers-reduced-motion` w CSS"

  Direct text is always better than proxy wording.
- Polonize words so the text reads more smoothly. *Label* -> "Labelki", "Labele"
