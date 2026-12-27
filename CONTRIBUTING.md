# Contribute to MilkUI

Thank you for your help. You do not need to write code. MilkUI is a beta, and a clear report from your router is a large help.

## Find the correct place

| You have | Go to |
| --- | --- |
| A bug in MilkUI on your OpenWrt router | [Bug report](https://github.com/REFFIXX/MilkUI/issues/new?template=bug-report.yml) |
| An idea | [Feature request](https://github.com/REFFIXX/MilkUI/issues/new?template=feature-request.yml) |
| A question, or help with your setup | [Q&A](https://github.com/REFFIXX/MilkUI/discussions/categories/q-a) |
| A router that works well with MilkUI | [Show and tell](https://github.com/REFFIXX/MilkUI/discussions/categories/show-and-tell) |
| A problem with the MilkFlint4 firmware on a Flint 4 | [MilkFlint4 issues](https://github.com/REFFIXX/MilkFlint4/issues) |
| A problem with the MilkFlint2 firmware on a Flint 2 | [MilkFlint2 issues](https://github.com/REFFIXX/MilkFlint2/issues) |

If you are not sure, report it here. A maintainer can move it.

## Report a bug

Before you write the report:

1. Install the newest MilkUI, if you can. Open **System → Upgrade**. Then try again.
2. Search the [open and closed issues](https://github.com/REFFIXX/MilkUI/issues?q=is%3Aissue). If your problem is there, add your details to that issue.
3. Write one report for each problem.

Give us these details:

- **The router model and the OpenWrt version.** They are on **System → About This Router**.
- **The MilkUI version.** It is on **System → Upgrade**. If MilkUI does not open, run `apk list -I milkui` on the router.
- **How you use it.** Tell us if MilkUI replaces LuCI or is next to LuCI.
- **The steps.** Start from a page that we can open. Write each click and each value.
- **What happened, and what you expected.** Copy the exact error text. If LuCI shows a different result, tell us.
- **What changed before the problem.** Examples are an upgrade, a new setting, or a package that you installed yourself.
- **The report from the router.** Open **Speed & Latency → Network Diagnostics** and select **Download redacted report**. For other problems, copy the related lines from **System → Logs**. If the installer stopped, copy all of its output.

**Remove private data before you post.** Issues are public. The redacted report hides IP addresses and MAC addresses. It can still contain other names. Read it first. Remove passwords, keys, tokens, Wi-Fi names, and device names. Also look at your screenshots.

This report is too short to use:

> AdGuard Home does not work.

This report is useful:

> - **Router:** GL.iNet GL-MT3600BE, OpenWrt 25.12.5
> - **MilkUI:** 0.1.0-beta2, next to LuCI
> - **Steps:** 1. Install AdGuard Home from the OpenWrt packages and start it. 2. Open the AdGuard Home page in MilkUI.
> - **Actual:** The page shows "Not set up yet".
> - **Expected:** The page shows that AdGuard Home is on.
> - **Log:** (the related lines from System → Logs)

## Suggest a feature

Tell us what you want to do and what stops you today. The problem is more useful to us than a finished design. Write one idea in each request.

## Change the code or the text

The source code of MilkUI is in [MilkFlint4](https://github.com/REFFIXX/MilkFlint4). One source makes the Flint 4 firmware and the MilkUI package.

- **The UI, the router code, the installer, or the package:** open the pull request in MilkFlint4. Its [development guide](https://github.com/REFFIXX/MilkFlint4/blob/main/docs/DEVELOPMENT.md) and the [package notes](https://github.com/REFFIXX/MilkFlint4/blob/main/milkflint/milkui/README.md) show how to build and test. Link the MilkUI issue, if there is one.
- **The README, this guide, or the issue forms:** open the pull request here, against `main`.
- **The `apk` branch:** do not change it. The release script writes the signed packages there.

For a large change, open an issue first. Then we can agree on the direction before you do the work.

## What happens next

A maintainer reads the report and can ask you for more details. If the fix needs a code change, the maintainer links the work in MilkFlint4. Your issue stays open here until a published version has the fix. We cannot promise a date.

## Maintainers and collaborators

If you have write access to this repository, you and your agents follow the [maintainer workflow](docs/MAINTAINER-WORKFLOW.md).
