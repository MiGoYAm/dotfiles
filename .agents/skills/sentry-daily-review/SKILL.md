---
name: sentry-daily-review
description: Review the last day of Sentry data and act on what it shows.
disable-model-invocation: true
---

# Sentry daily review

Read the last 24 hours of production data in the Sentry projects this repo
deploys to the way a senior
engineer reads production, and use what it shows to make the system better.
Look for where the system hurts, acute or chronic: acute is what changed
against the days before, chronic is what an experienced engineer would call
bad even though it has always been that way.

Something is worth attention when it costs something: users' time or trust,
the system's resources, engineers' ability to read production, or the margin
before the next outage. Anything you cannot explain is worth a look too.
Rank findings by what they cost and how sure you are of the cause.

Start by finding out everything the project sends to Sentry, and read all of
it before you settle on findings. Follow each finding into its traces,
events, and code until evidence beyond one event or trace confirms its
cause. Before acting on a finding, look for earlier handling: an open PR or
branch, or a Sentry issue that is assigned, ignored, or resolved in the next
release. Link to it, and act again only when new evidence changes the
picture.

## Findings

When a finding is a Sentry issue, close it out with
[fix-sentry-issue](../fix-sentry-issue/SKILL.md). The limits on **Fix**
below apply to its fixes too.

- **Fix** when the cause is in this repo and the change is small and clearly
  better. Ship with [full-stop](../full-stop/SKILL.md), one PR per cause,
  with the Sentry evidence in the description.
- **Propose** when the change needs a design decision, touches code another
  team owns, or trades one cost for another. State the cause, the evidence,
  the change, and the expected gain. Changes to Sentry settings, such as
  sample rates, filters, or ignoring issues, are always proposals.
- **Leave** what is expected and costs nothing, or what is outside your
  reach, and say why.

You are done when everything the project sends has been read, every finding
has an outcome, and every Fix PR has reached full-stop's handoff. A summary
that names a next step is not the end: take the step. Finish with a report
of findings in rank order, each with its evidence, outcome, and PR or
proposal.
