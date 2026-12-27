# MilkUI agent instructions

MilkUI is an installable UI and backend package for stock OpenWrt 25.12 and newer. This repository publishes the beta and has its public issue tracker. **The source code is not here.** It is in [MilkFlint4](https://github.com/REFFIXX/MilkFlint4), which builds the Flint 4 firmware and the MilkUI package from the same source.

## Find the repository that owns the change

| Change | Repository and path |
| --- | --- |
| A page, a text in the UI, or other UI behavior | MilkFlint4: `milkflint/ui` |
| Router-side code that the pages call | MilkFlint4: `package/milkflint/milkflint-ui` |
| Package build, first start, start page, or stock OpenWrt tests | MilkFlint4: `milkflint/milkui` |
| The installer | MilkFlint4: `milkflint/milkui/files/install.sh` |
| Package version and release notes | MilkFlint4: `milkflint/milkui/version` and `milkflint/milkui/notes/` |
| README, media, contribution guide, issue forms, and agent instructions for MilkUI | This repository, branch `main` |
| Published packages, signed package list, and published installer | This repository, branch `apk`. The release script writes it. Do not edit it by hand. |

A bug that a person sees in MilkUI stays in this issue tracker, also when the fix is in MilkFlint4. For the fix:

1. Keep the user report here.
2. Open or reuse an implementation issue in MilkFlint4. Link the two issues.
3. Work in a MilkFlint4 checkout. Read its [AGENTS.md](https://github.com/REFFIXX/MilkFlint4/blob/main/AGENTS.md) first and follow its checks. Do not copy its source into this repository.
4. In the MilkFlint4 PR, write `Part of REFFIXX/MilkUI#N`. Do not use a closing keyword for the MilkUI issue, because a merge does not give the fix to users.
5. Close the MilkUI issue when a published version has the fix. Name that version on the issue.

## Find out which flow applies

Run `gh repo view REFFIXX/MilkUI --json viewerPermission --jq .viewerPermission` before you change files. For work in MilkFlint4, run the same check for that repository.

- **`WRITE`, `MAINTAIN` or `ADMIN`:** you work for a collaborator. Follow the collaborator flow below.
- **Other results:** you work for an outside contributor. Follow [CONTRIBUTING.md](CONTRIBUTING.md). A tracking issue is not necessary.
- **`gh` is missing or not signed in:** ask the person which one applies.

## Collaborator flow

GitHub issues are the shared record. Your own to-do list, memory, or plan file does not replace them. Read-only reviews and proposals do not need an issue.

1. **Before the first edit:** search for an issue and reuse it, or create one. Set its type, one `board:` label, and the human as assignee. Verify that it is on the board.
2. **When work starts, stops, or goes to review:** set the board status. Write the blocker or the next step on the issue.
3. **When you open a PR:** assign the human and link the issue. Use `Fixes #N` only if the merge completes the issue. If not, use `Part of #N`.
4. **Before you say that the work is done:** read the issue and its board entry again. Verify the assignee, label, status, and PR link. Give the person the issue link.

The commands, labels, and boards are in the [maintainer workflow](docs/MAINTAINER-WORKFLOW.md). MilkUI and MilkFlint4 have different board numbers. Use native sub-issues for work that another person could pick up. If you cannot write to GitHub, give the person the issue text and say that the work is not tracked yet.

## Check before changing or shipping

- Check the working tree, current GitHub `main`, and the latest release before you edit. Preserve existing work.
- This repository has no build and no automated tests. Check that links open, that YAML is valid, and that each label in an issue form exists.
- Keep the README, issue forms, and contribution guide in agreement with the published package. The installer in MilkFlint4 defines the supported routers. The UI source defines the page names.
- Package lifecycle changes need tests on stock OpenWrt in MilkFlint4. Include LuCI coexistence, update, and removal when they apply.
- When you change a shared rule here, check if the same file in MilkFlint4 needs the change too.
- The owner authorizes each release. The owner publishes with `milkflint/milkui/release.py` in MilkFlint4. Do not publish, push to `apk`, or create a tag or release without that authorization.
