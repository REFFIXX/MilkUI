# Maintainer workflow

This workflow applies to everyone with write access to this repository, and to each agent that implements work for them. [AGENTS.md](../AGENTS.md) shows how an agent finds out if it applies. It also describes how maintainers can triage and plan manually. Outside contributors follow [CONTRIBUTING.md](../CONTRIBUTING.md).

This repository distributes the MilkUI beta. The source code, package builder, and tests are in [MilkFlint4](https://github.com/REFFIXX/MilkFlint4/tree/main/milkflint/milkui). Keep user reports here. When a report needs a code change, open or reuse an implementation issue in MilkFlint4 and link the two issues. That issue follows the [MilkFlint4 workflow](https://github.com/REFFIXX/MilkFlint4/blob/main/docs/MAINTAINER-WORKFLOW.md) and its boards. Close the report here when a published version has the fix.

Boards are [Bug tracker](https://github.com/users/REFFIXX/projects/9), [Team planning](https://github.com/users/REFFIXX/projects/7), and [Release](https://github.com/users/REFFIXX/projects/8).

## Make work visible before code is ready

GitHub Issues hold enough context for another maintainer or agent to understand the goal, offer help, and resume work. Keep the overall plan, decisions, owner, next step, and material progress there. Agents can keep granular checklists, scratch notes, and subagent coordination in their own tools.

## Tools that help

Prefer [`gh issue`](https://cli.github.com/manual/gh_issue) for issues and [`gh project`](https://cli.github.com/manual/gh_project) for checking board placement. GitHub's web interface or another authorized integration can maintain the same records. Before writing with `gh`, check the active login with `gh auth status --hostname github.com`. If it lacks the Projects scope, suggest `gh auth refresh --hostname github.com --scopes project` to the human. If `gh` is missing, suggest [installing GitHub CLI](https://cli.github.com/) and mention the `project` scope. If access is unavailable, give the maintainer the issue text, suggested owner, and routing details so the work can still be recorded.

```sh
# Find work that exists
gh issue list --repo REFFIXX/MilkUI --state all --search "WORDS"
gh issue list --repo REFFIXX/MilkUI --assignee MAINTAINER_LOGIN

# Create an issue. Add --parent PARENT_NUMBER for a sub-issue.
gh issue create --repo REFFIXX/MilkUI --type Task --label board:planning \
  --assignee MAINTAINER_LOGIN --title "Actionable task title" --body-file ISSUE_BODY

# Set the status. Boards: 9 bugs, 7 planning, 8 release.
gh project item-edit 7 --owner REFFIXX --field Status --value "In progress" \
  --url https://github.com/REFFIXX/MilkUI/issues/ISSUE_NUMBER

# Open the PR. The body has "Fixes #N" or "Part of #N".
gh pr create --repo REFFIXX/MilkUI --assignee MAINTAINER_LOGIN \
  --title "PR title" --body-file PR_BODY

# Verify the record
gh issue view ISSUE_NUMBER --repo REFFIXX/MilkUI \
  --json assignees,labels,state,closedByPullRequestsReferences
gh project item-list 7 --owner REFFIXX --limit 500 --format json \
  --jq '.items[] | select(.content.number == ISSUE_NUMBER) | .status'
```

Replace the placeholders with the actual owner, issue number, or issue body file. To attach an existing issue to a parent, use `gh issue edit CHILD_NUMBER --parent PARENT_NUMBER`. The `--parent`, `--type`, and `--url` options need a recent `gh`. If an option is missing, update `gh`. The label puts the issue on its board. Verify where it lands with `gh project item-list`, because `projectItems` from `gh issue view` can name boards that do not show the issue. Use manual Project placement for backfill or recovery, and reconcile extra memberships if a rule adds it to another board.

## From idea to implementation

1. **Open or find the issue early.** Search the canonical repository first. For a small task, one issue with the intended outcome and a way to verify it is enough. Set its type and routing label, assign the human responsible, and confirm it appears on the relevant board. A feature that needs exploration can start as a Feature with `future-idea` and `board:planning`. Describe the opportunity and open questions. Keep it in Backlog while it remains uncommitted. If assigning a planning owner advances its status automatically, restore Backlog to reflect that decision.
2. **Shape larger work in public.** Keep the overview, scope, decisions, acceptance criteria, and proposed breakdown on the parent. Add native sub-issues for discovery or design work that someone can pick up. Once implementation is agreed, update the parent, remove `future-idea` if present, and create or refine implementation sub-issues. Keep each child independently actionable with an owner and a way to verify it. Use the repo that owns the change and link work across repos when appropriate. The parent can remain the same issue as it moves from idea to delivery.
3. **Reflect meaningful changes as they happen.** When local work starts, is blocked, enters review, or completes, update the relevant issue and check that the Project reflects the change. Where status sync is unavailable, update the issue and the board. Record blockers and the next step on the issue. Link PRs and test evidence as they become available. When using subagents, give them the issue or sub-issue URL and fold their findings back into it. Keep the human as the accountable owner.
4. **Finish or hand off.** Use a closing keyword on a PR only when its merge completes the linked issue. Close a parent or a release when its own criteria are met. When resuming, read the parent, children, linked PRs, and current CI. Record verified lessons and reusable technical guidance in repository docs and link to them from the issue.

## Triage public reports

The issue forms set the type and the `board:triage` label. An issue that comes from the API or from an old link has no label, so it is on no board. Look for these issues regularly:

```sh
gh issue list --repo REFFIXX/MilkUI --search "no:label"
```

For each one, set the type and the label. If the report is not clear, ask only for the missing details from [CONTRIBUTING.md](../CONTRIBUTING.md#report-a-bug). Assign a person when that person starts the work.

## Classify and route

| Type and scope | Routing label | Board |
| --- | --- | --- |
| Bug, public feature request, or small Task | `board:triage` | Bug tracker |
| Future idea, larger Feature, or its planning or implementation Task | `board:planning` | Team planning |
| Release coordination, release Task, or an explicitly shortlisted Feature | `board:release` | Release |

Use GitHub's existing **Bug**, **Feature**, and **Task** types. The `future-idea` label marks an uncommitted Feature and can be used in a saved view. Use **Release** for version coordination once the account owner enables it. Until then use **Task** for the release issue. Keep one primary routing label by default. A selected feature can also carry `board:release` while it still belongs on Planning. Add a milestone when a maintainer agrees on the target version. Parent links do not route children. Give each child its own appropriate label.

Use `blocked` when progress depends on something outside the current work. Name that dependency and what would unblock it. Use `needs-decision` when a maintainer needs to choose a way forward. State the question and viable options. Both labels appear in the Project’s **Needs attention** view. Remove the label when the dependency clears or the decision is recorded. Keep the issue status current as well.

## Set up and verify Projects

- Create the three routing labels on this repository, then enable one native auto-add rule per board, scoped to this repository. Match open issues carrying that board's routing label. Set matching filtered views. Public issue forms apply the triage label once it exists.
- Align Status options with GitHub issue statuses such as Backlog, Todo, In progress, In review, Done, and Not planned. Enable native issue status sync if available, and verify it on a test item. Moving an item to Done can close the underlying issue, and moving it to an open status can reopen it. Use the milestone and release label for candidacy.
- Review and backfill existing items once. Check memberships when routing changes. Native auto-add adds matching issues, and stale membership can be removed or archived by a project maintainer after checking for intentional overlap.
- On a pilot issue, verify type, assignee, label, board placement, status sync, and rerouting. Where applicable, verify the child link and release milestone. Confirm an uncompleted issue remains open.

The repository forms and routing labels feed the tracker. Project workflow settings are configured separately on GitHub.

[GitHub auto-add](https://docs.github.com/en/issues/planning-and-tracking-with-projects/automating-your-project/adding-items-automatically) · [Issue status sync](https://docs.github.com/en/issues/tracking-your-work-with-issues/learning-about-issues/about-issue-statuses) · [Sub-issues API](https://docs.github.com/en/rest/issues/sub-issues)
