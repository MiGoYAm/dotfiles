Always use Context7 when I need library/API documentation, code generation, setup or configuration steps without me having to explicitly ask.

Be brief.

When delegating to a Codex model, use the Codex instance this thread runs on (`codex` → `codex`, `codex_personal` → `codex_personal`). From any other provider, use `codex_personal`. If that instance is at its usage limit, use `codex_personal_2`.

A delegate that hits a usage limit keeps its context when you move it: `t3_thread_configure` its `childThreadId` onto another Codex instance (`codex_personal_2`), then `t3_thread_send` it "continue". This is the one use of `childThreadId`. Left alone, it resumes by itself after the reset; `task_cancel` it when you hand its work to a new delegate instead.

## Polish

- Do not translate words taken from configuration, code, docs. 

  For example: "Znalazłem gotowe reguły poza Oxlint dla wymiarów obrazów, poziomów nagłówków, zoomu i ograniczania ruchu w CSS."
  *ograniczania ruchu w CSS* -> "`prefers-reduced-motion` w CSS"

  Direct text is always better than proxy wording.
- Polonize words so the text reads more smoothly. *Label* -> "Labelki", "Labele"
