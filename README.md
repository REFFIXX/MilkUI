> [!IMPORTANT]
> **MilkUI is now [LinkUI](https://github.com/REFFIXX/LinkUI).** The same UI for every router with OpenWrt, with a more professional name and look. You have MilkUI? Open **System → Upgrade** and press the button: your settings and your theme stay. New here? Start at [LinkUI](https://github.com/REFFIXX/LinkUI#readme). Everything here stays online.

<p align="center">
  <img src="media/banner.svg" width="100%" alt="MilkUI. Complete UI for OpenWRT - Smooth, Milky and Amazing. Now in beta.">
</p>

<p align="center">
  <b>One smooth, milky UI for every OpenWrt router.</b><br>
  No account. No cloud. Just your router, finally nice to use.
</p>

<p align="center">
  <a href="https://github.com/REFFIXX/MilkUI/releases"><img src="https://img.shields.io/github/v/release/REFFIXX/MilkUI?include_prereleases&label=beta&color=ffd866&style=flat-square&labelColor=2d2a2e" alt="The newest beta"></a>
  <a href="https://openwrt.org"><img src="https://img.shields.io/badge/for-OpenWrt-78dce8?style=flat-square&labelColor=2d2a2e" alt="For OpenWrt"></a>
  <a href="https://milkflint.dk/demo4/"><img src="https://img.shields.io/badge/taste%20it-live%20demo-a9dc76?style=flat-square&labelColor=2d2a2e" alt="Live demo"></a>
  <a href="https://milkflint.dk"><img src="https://img.shields.io/badge/website-milkflint.dk-ab9df2?style=flat-square&labelColor=2d2a2e" alt="milkflint.dk"></a>
</p>

<h2><img src="https://img.shields.io/badge/%E2%97%8F-ff6188?style=flat-square" alt=""> The first glass is served</h2>

It started on two routers: **[MilkFlint4](https://github.com/REFFIXX/MilkFlint4)** for the Flint 4 and **[MilkFlint2](https://github.com/REFFIXX/MilkFlint2)** for the Flint 2. Then somebody on Discord said it out loud:

> You need to make milkflint for all OpenWrt routers.. call it MilkUI or something.
>
> Mate you'll change the game if you can nail it and make it universal

Challenge accepted. **MilkUI** takes the UI out of the firmware, so that it runs on the router you already have.

<h2><img src="https://img.shields.io/badge/%E2%97%8F-ff6188?style=flat-square" alt=""> Install</h2>

> [!NOTE]
> This is a **beta**. Make a backup of your router first (LuCI: **System → Backup**).

Log in to your router with SSH, and run this line:

```sh
sh -c "$(wget -qO- https://raw.githubusercontent.com/REFFIXX/MilkUI/apk/install.sh)"
```

It looks at your router first. When it does not fit, it says why and changes nothing. Then it asks how you want it:

| | The address of the router opens | LuCI |
|---|---|---|
| **1. Replace LuCI** (suggested) | MilkUI | stays on the router, and opens under **LuCI Access** |
| **2. Next to LuCI** | LuCI, as now | as it is. MilkUI is at `/milkui/` |

**You need** OpenWrt **25.12 or newer**, 128 MB of memory, and about 3 MB of room. Routers with an old `swconfig` switch, and the firmware of GL.iNet, ASUS, and others, do not fit.

<details>
<summary><b>Update, OpenWrt upgrades, and how to remove it</b></summary>

- **Update:** **System → Upgrade** in MilkUI. From an older beta: `apk update && apk add -u milkui`
- **Upgrade OpenWrt:** the same page gets you the new version with your own packages in it.
- **After an upgrade of OpenWrt** with your settings kept, MilkUI installs itself again as soon as there is internet. Until then you have LuCI.
- **Remove:** `apk del milkui`. LuCI is the start page again. Your settings of MilkUI stay in `/etc/config/milkui`, in case you come back.

</details>

<table>
  <tr>
    <td width="50%"><a href="https://milkflint.dk/demo4/#/dashboard"><img src="media/home.png" alt="Home: ping, internet, Wi-Fi, and devices"></a></td>
    <td width="50%"><a href="https://milkflint.dk/demo4/#/vlans"><img src="media/vlans.png" alt="VLANs and Ports: a map of the sockets on the router"></a></td>
  </tr>
</table>

<p align="center"><sub>This is MilkFlint4, where it all comes from. <b><a href="https://milkflint.dk/demo4/">▶ Click around in the live demo</a></b>, no router needed.</sub></p>

<h2><img src="https://img.shields.io/badge/%E2%97%8F-fc9867?style=flat-square" alt=""> What it brings to your router</h2>

<table>
  <tr>
    <td width="50%" valign="top">
      <p><b>🥛 Install it, don't flash it</b><br>
      A package on the OpenWrt you already run. Your firmware and your settings stay yours.</p>
    </td>
    <td width="50%" valign="top">
      <p><b>🧠 It knows your router</b><br>
      It looks at the radios, ports, and extras your router really has, and shows only the pages that fit.</p>
    </td>
  </tr>
  <tr>
    <td valign="top">
      <p><b>🛟 You can't lock yourself out</b><br>
      A change that cuts you off goes back by itself. <b>Try it</b> makes a change live for five minutes, and it stays only if you keep it.</p>
    </td>
    <td valign="top">
      <p><b>📶 Wi-Fi that makes sense</b><br>
      Names, guests, roaming, and mesh with simple switches. The deep settings are one click further in.</p>
    </td>
  </tr>
  <tr>
    <td valign="top">
      <p><b>🌍 See your network live</b><br>
      Who is online, what they use, and where in the world it goes. The data stays on your router.</p>
    </td>
    <td valign="top">
      <p><b>🔒 Privacy without a manual</b><br>
      VPN, ad blocking, and secure DNS, set up from pages a human can read. The firewall log shows who knocks, and from which country.</p>
    </td>
  </tr>
  <tr>
    <td valign="top">
      <p><b>⬆️ A new OpenWrt, with your packages</b><br>
      One button makes an image with everything you have installed. Your settings stay, and MilkUI comes back by itself.</p>
    </td>
    <td valign="top">
      <p><b>🧩 Install from the page</b><br>
      AdGuard Home, banIP, Tailscale, Smart Queue, and more: missing on your router? Its page installs it for you.</p>
    </td>
  </tr>
  <tr>
    <td valign="top">
      <p><b>🏨 Internet from another Wi-Fi</b><br>
      The Wi-Fi of a hotel or a phone as your internet, or as the backup for the cable. Does the hotel want a login? One press takes you there. Your own Wi-Fi stays on.</p>
    </td>
    <td valign="top">
      <p><b>🧸 A network for each kind of device</b><br>
      Up to eight guest and IoT networks, each on its own. One cable takes them to a switch or another access point.</p>
    </td>
  </tr>
  <tr>
    <td valign="top">
      <p><b>🌱 Easy for beginners, open for experts</b><br>
      Clear words first, and a <b>Why?</b> where a choice matters. LuCI stays right there when you want it.</p>
    </td>
    <td valign="top">
      <p><b>✨ Smooth everywhere</b><br>
      The Monokai milk look, soft motion, and pages that work as well on a phone as on a big screen.</p>
    </td>
  </tr>
</table>

<h2><img src="https://img.shields.io/badge/%E2%97%8F-ffd866?style=flat-square" alt=""> The road to milk</h2>

- [x] 🧪 Prove it on one router: **[MilkFlint4](https://github.com/REFFIXX/MilkFlint4)**
- [x] 👯 Prove it can move to another: **[MilkFlint2](https://github.com/REFFIXX/MilkFlint2)**
- [x] 🔍 Teach the UI to find out what a router can do
- [x] 📦 Turn it into a package
- [ ] 🤝 First testers, with all kinds of routers **← we are here**
- [ ] 🥛 Milk for everyone

The source code is in [MilkFlint4](https://github.com/REFFIXX/MilkFlint4), so that a fix there is a fix here too.

<h2><img src="https://img.shields.io/badge/%E2%97%8F-a9dc76?style=flat-square" alt=""> Want to help?</h2>

- ⭐ **Star the repo**, so that more people find it.
- 💬 **[Open an issue](https://github.com/REFFIXX/MilkUI/issues)** and tell us which router you have, what works, and what does not.
- 🧈 Have a Flint 2 or Flint 4? You can have the whole thing **today**: [MilkFlint2](https://github.com/REFFIXX/MilkFlint2) · [MilkFlint4](https://github.com/REFFIXX/MilkFlint4)

<br>

<p align="center">
  <b>Smooth. Milky. AMAZE AMAZE.</b><br>
  <sub>MilkUI is a community project for <a href="https://openwrt.org">OpenWrt</a>, and not made by the OpenWrt project.</sub>
</p>
