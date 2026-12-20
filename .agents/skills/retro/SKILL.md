---
name: retro
description: Review T3 Code sessions from a given window and improve the agent setup.
disable-model-invocation: true
---

# Agent setup retro

Find, from transcript evidence, where the agent setup costs the user time,
tokens, or trust, and fix the causes. The setup is everything an agent runs
with: instruction files, skills, MCP servers, CLIs such as `agent-browser`,
harness settings, and repository guardrails.

The state of the user's work, such as uncommitted changes, open PRs, or code
decisions an agent is waiting on, is not a finding. Report it only when the
setup caused it.

## 1. Collect

Find the previous `retro` threads. Read their summaries for open
problems and for fixes waiting to be checked.

Read every T3 Code thread active inside the window, including subagent
threads and their tool calls. Skip this retro's own thread and earlier retro
runs. T3 Code's database, `~/.t3/userdata/statev2.sqlite`, opened read-only,
serves counts across many threads. It stores no token usage and none of the
context injected into the model; for those, follow a thread to its
harness's own session store.

The friction log in `~/.friction-log/agent/issues/<target>/` is an input to
analyze, like the transcripts. Read every open entry: all targets in global
scope, the project's target in project scope. Each entry is a finding someone
already filed; match it to transcript evidence from the window and merge it
with your own findings for the same cause. The friction log is read-only
input: friction the retro finds, including in its own run, goes into the
summary.

Read the whole window, batch by batch, until every thread is accounted for.
When it holds more than about 30 threads, give size-balanced batches to
subagents with one shared brief: the scope, the categories below, and the
required finding format. A finding is: statement, category, thread link,
short quote with timestamp, likely cause or `unclear`.

## 2. Find

Read adversarially. Each category names what to hunt for:

- **Corrections**: the user repeating, rephrasing, interrupting, saying "no",
  doing the work themselves, or abandoning the thread.
- **Instructions**: rules ignored, unrequested scope, needless questions,
  stopping short, success claimed without verification.
- **Skills**: a skill that should have loaded and did not, loaded and was
  ignored, added ceremony, or conflicts with another skill or repo rule.
  A recurring manual procedure with no skill is a candidate for a new one.
- **Tool economy**: expensive or repeated calls, oversized outputs, retries
  after the same error, a CLI or MCP used where a cheaper one exists.
- **MCP and CLIs**: servers that failed to connect, tools never used in the
  window (pure context load), auth or permission failures, flaky commands.
- **Information access**: the agent guessed where docs, logs, or read-only
  access to a service would have answered.
- **Navigation**: long searches for files or conventions a pointer would
  settle.
- **Automated checks**: mistakes a lint rule, type check, test, or hook would
  have caught. Check whether that check already exists but is unwired first.
- **Delegation**: overspawning, vague subagent briefs, subagent results
  accepted without verification.
- **Communication**: length, language, untranslated terms the user wants
  kept, links the user cannot open.
- **Over-constraint**: instructions from the harness prompt, `AGENTS.md`,
  skills, and the user's request that clash, so the agent deliberates
  between them or obeys one against the user's intent. Also rules the model
  would follow by judgement anyway, examples that narrow its approach, the
  same instruction repeated in several places, and `AGENTS.md` lines that
  restate what the repository shows.

## 3. Verify

A finding is a lead until checked. Before it drives a fix:

- Rule out artifacts of your own extraction or truncation.
- Count it: how many threads, how many occurrences.
- Check claims about harness, MCP, or CLI behavior against the installed
  version's docs or `--help`, not memory.
- For each fix in the previous summary marked `applied`, check whether its
  problem recurred in the window. Mark it `worked` or `failed`.

## 4. Report

Rank problems by how fundamental they are: broken foundations (a skill or
server that never loads, config not deployed) first, then recurring patterns,
then isolated incidents. For each: count, one or two pieces of evidence with
thread links or friction entry paths, likely cause, proposed fix. List
failed fixes from earlier runs at the top.

Let the user answer point by point; their answers define the fix list.

## 5. Fix

Delete or loosen an instruction before writing a new one. Replace a rule with the outcome it protects ("match the surrounding
code"), an example with a more expressive interface (enum parameters, script
flags), and upfront detail with a skill or file behind a pointer. Keep
`AGENTS.md` to gotchas. Prefer a deterministic check over a written rule for
mechanical mistakes. Keep fixes small, one logical change per commit. Write
fixes to stand on their own, with no references to the retro or its
evidence.
