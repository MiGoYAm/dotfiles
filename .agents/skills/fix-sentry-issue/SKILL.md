---
name: fix-sentry-issue
description: Apply when fixing, investigating, or triaging a Sentry issue, or when the user shares a Sentry link, issue ID, or event ID.
---

# Fix Sentry issue

Done means the issue has an evidence-backed disposition. Record the cause and
evidence for a fix or resolution, the rationale and reopening condition for an
archive, or the missing evidence for an issue left open.

## Cause

Start from Sentry MCP: the issue, its events and breadcrumbs, and
sibling issues whose stack traces hit the same code; siblings often share
the cause and the fix. Sentry's traces, logs and releases can matter even
when the issue does not point to them.

The cause is found when evidence beyond one event or a failed reproduction
backs it: the failing code in the affected release, its state on the target
branch and in Git history, which releases still report it, and a
reproduction when one is possible.

## Outcomes

T3's `link_issue` does not accept Sentry issues; the links below live in
Sentry and in the PR description.

- **Resolved** means recurrence is unexpected because the fix landed or the
  incident cleared. Link the fixing commit or release when available so Sentry
  can flag recurrence in a newer release as a regression.
- **Archived** means recurrence is acceptable within a defined tolerance and
  warrants action only if that tolerance is exceeded. Use it for verified
  low-impact issues. Prefer `Archive Until Escalating`, or set a time, event
  count, or affected-user threshold when it better defines when to revisit.

- **Already fixed on the target branch.**: Resolve the issue in Sentry with
  `update_issue` and `inCommit` set to the fixing commit SHA, or with a
  comment naming the fix when Sentry rejects the SHA.
- **Transient cause that has cleared**, such as a stale cache entry. Comment
  with the cause and evidence, then resolve.
- **External cause**, such as a database outage or a 5xx from another
  service. Change this code only if it handles the failure badly. Comment on
  the issue with the cause and evidence. Resolve it once the cause has cleared; 
  otherwise leave it open.
- **Bug in current code**: fix the cause and every sibling that shares it.
  Link each issue in the PR description with `Fixes <SENTRY-SHORT-ID>`;
  Sentry resolves it when a release includes the merge commit. Ship with
  [full-stop](../full-stop/SKILL.md).
- **Unknown**: leave open and report the missing evidence.
