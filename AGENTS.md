# MilkUI

MilkUI is an installable UI and backend package for supported stock OpenWrt. This repository publishes the beta and hosts its issue tracker. The [package builder and stock OpenWrt tests](https://github.com/REFFIXX/MilkFlint4/tree/main/milkflint/milkui) live in MilkFlint4.

## Maintainer-directed work

Follow the [maintainer workflow](docs/MAINTAINER-WORKFLOW.md). Reuse or open the GitHub issue before implementing, set its type and routing label, and assign it to the directing human maintainer or their named owner. Use native sub-issues for larger work. Record handoffs and verification on issues. This applies to maintainer-directed implementation. Public contributions and read-only or proposal-only work carry no issue requirement.

## Distribution

Keep the advertised package version, signed APK source, installer and compatibility notes aligned. Package lifecycle changes need verification on stock OpenWrt, including LuCI coexistence and upgrade or removal as applicable. Follow the source repository's test workflow for changes to the implementation. Publish releases only when the maintainer authorizes it.
