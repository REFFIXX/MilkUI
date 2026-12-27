# MilkUI

MilkUI is an installable UI and backend package for supported stock OpenWrt. This repository publishes the beta and hosts its issue tracker. The [package builder and stock OpenWrt tests](https://github.com/REFFIXX/MilkFlint4/tree/main/milkflint/milkui) live in MilkFlint4.

## Maintainer-directed work

Make work visible early so another maintainer or agent can follow or resume it. Open or reuse a GitHub issue, assign the responsible human, and verify it appears on the relevant Project. Keep the overall plan and meaningful progress there, with native sub-issues for work others could pick up. Prefer the GitHub CLI when available. See the [maintainer workflow](docs/MAINTAINER-WORKFLOW.md) for planning, routing, handoffs, and tooling. Read-only reviews, proposals, and outside contributions can proceed without creating tracking issues.

## Distribution

Keep the advertised package version, signed APK source, installer and compatibility notes aligned. Package lifecycle changes need verification on stock OpenWrt, including LuCI coexistence and upgrade or removal as applicable. Follow the source repository's test workflow for changes to the implementation. Publish releases only when the maintainer authorizes it.
