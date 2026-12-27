# Maintainer workflow

This workflow applies to agents implementing work for a repository maintainer. It also describes how maintainers can triage and plan manually. Public contributors, read-only review, and proposal-only requests have no issue-creation requirement. Posting, assignment, and board changes should stay within the authority granted by the directing maintainer.

This repository distributes the MilkUI beta. The package builder and shared implementation currently live in [MilkFlint4](https://github.com/REFFIXX/MilkFlint4/tree/main/milkflint/milkui). Keep user reports here. Link implementation work in that repo when it needs a code change there.

Boards are [Bug tracker](https://github.com/users/REFFIXX/projects/9), [Team planning](https://github.com/users/REFFIXX/projects/7), and [Release](https://github.com/users/REFFIXX/projects/8).

## Use GitHub CLI for tasks and Projects

Use [`gh issue`](https://cli.github.com/manual/gh_issue) to search, read, create, assign, edit and hand off work. Use [`gh project`](https://cli.github.com/manual/gh_project) to inspect boards and verify routing. Check the active login with `gh auth status --hostname github.com` before writing. If Project commands report a missing scope, tell the human that Projects write access requires the `project` scope and that they can grant it with `gh auth refresh --hostname github.com --scopes project`. If `gh` is missing, propose [installing GitHub CLI](https://cli.github.com/) to the human and mention that same scope. If you cannot access the tracker, surface the blocker and give the human the issue text and routing details so they can record the work.

```sh
gh issue list --repo REFFIXX/MilkUI --assignee MAINTAINER_LOGIN
gh issue view ISSUE_NUMBER --repo REFFIXX/MilkUI
gh issue create --repo REFFIXX/MilkUI --type Task --label board:planning \
  --assignee MAINTAINER_LOGIN --title "Actionable task title" --body-file ISSUE_BODY
gh project item-list 7 --owner REFFIXX --format json
```

Replace the placeholders with the actual owner, issue number, or issue body file. For a native sub-issue, create and label the child, get its numeric database ID with `gh api repos/REFFIXX/MilkUI/issues/CHILD_NUMBER --jq .id`, and attach it with `gh api --method POST repos/REFFIXX/MilkUI/issues/PARENT_NUMBER/sub_issues -F sub_issue_id=CHILD_DATABASE_ID`. Verify the child under the parent and check the expected board with `gh project item-list`. The configured label-based auto-add workflow picks up the issue. Use manual Project placement for backfill or recovery when the expected item is missing.

## Start and hand off work

1. Search the canonical repository for an existing issue before opening one. Reuse it if it covers the requested goal. Otherwise create an issue before implementation, with the problem, intended outcome, and how to verify it. Set its type, routing label, and one accountable human assignee. Use the maintainer who delegated the work or the owner they name. Check the actual GitHub login rather than inferring it from a local commit identity.
2. Keep a small change in one issue. For multiple independently deliverable pieces, keep the full plan, decisions, and acceptance criteria on the parent issue. Put task-specific details on the relevant native sub-issue. Give each child its own scope, verification, type, label, and human owner. Use the repo where the change belongs. Link related issues across repos if they concern separate deliverables. Local task tracking and subagents can help execute the work.
3. When resuming, start from the human's assigned issues, read the parent and children, and check linked PRs and current CI. Record decisions, blockers, the next action, and test evidence on the relevant issue. Use a closing keyword on a PR only when merging it completes that issue. Close the parent or release when its own acceptance criteria are met.
4. Write verified, reusable lessons and technical constraints in repository docs and link them from the issue where they were learned. Keep active work and handoffs in GitHub Issues.

## Classify and route

| Type and scope | Routing label | Board |
| --- | --- | --- |
| Bug, public feature request, or small Task | `board:triage` | Bug tracker |
| Larger Feature or its implementation Task | `board:planning` | Team planning |
| Release coordination, release Task, or an explicitly shortlisted Feature | `board:release` | Release |

Use GitHub's existing **Bug**, **Feature**, and **Task** types. Use **Release** for version coordination once the account owner enables it. Until then use **Task** for the release issue. Keep one primary routing label by default. A selected feature can also carry `board:release` while it still belongs on Planning. Add a milestone when a maintainer agrees on the target version. Parent links do not route children. Give each child its own appropriate label.

## Set up and verify Projects

- Create the three routing labels on this repository, then enable one native auto-add rule per board, scoped to this repository. Match open issues carrying that board's routing label. Set matching filtered views. Public issue forms apply the triage label once it exists.
- Align Status options with GitHub issue statuses such as Backlog, Todo, In progress, In review, Done, and Not planned. Enable native issue status sync if available, and verify it on a test item. Moving an item to Done can close the underlying issue, and moving it to an open status can reopen it. Use the milestone and release label for candidacy.
- Review and backfill existing items once. Check memberships when routing changes. Native auto-add adds matching issues, and stale membership can be removed or archived by a project maintainer after checking for intentional overlap.
- On a pilot issue, verify type, assignee, label, board placement, status sync, and rerouting. Where applicable, verify the child link and release milestone. Confirm an uncompleted issue remains open.

The repository forms and routing labels feed the tracker. Project workflow settings are configured separately on GitHub.

[GitHub auto-add](https://docs.github.com/en/issues/planning-and-tracking-with-projects/automating-your-project/adding-items-automatically) · [Issue status sync](https://docs.github.com/en/issues/tracking-your-work-with-issues/learning-about-issues/about-issue-statuses) · [Sub-issues API](https://docs.github.com/en/rest/issues/sub-issues)
