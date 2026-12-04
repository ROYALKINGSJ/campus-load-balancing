# Campus Load Balancing

### Use your laptop's Wi-Fi and your Android phone's USB connection together.

A beginner-friendly guide for **Windows, macOS and Linux**, put together by Sanskar for the campus community. Uses the free, open-source **NetMerge** project. Macs also use **TetherKitNext** to connect an Android phone over USB.

**What you could gain:** if your laptop and phone each receive roughly 30 Mbps independently, suitable downloads could approach 60 Mbps combined — about **7.5 MB/s before overhead**. This is a possibility, not a promised speed.

**Jump to:** [Before starting](#before-starting) · [Windows](#windows) · [Mac](#macos) · [Linux](#linux) · [Check it works](#check-that-both-connections-work) · [What gets faster?](#what-gets-faster) · [Troubleshooting](#troubleshooting)

## The idea, in plain English

Your laptop has two ways to reach the internet:

1. **Laptop → campus Wi-Fi → internet.**
2. **Laptop → USB cable → Android phone → campus Wi-Fi → internet.**

NetMerge distributes separate internet connections across those two paths. This is **load balancing**. It does not turn every individual connection into a faster one.

This can help on a network that gives each device a separate allowance, provided there is spare capacity in the campus network. If the limit is shared across your account, router or access point, using two devices may not increase your total. The per-device cap on your network needs testing; this guide does not claim an official MAHE/iBus policy.

Use your own authorized device registrations and follow your campus network rules.

## Before starting

You need:

- A laptop connected to Wi-Fi and an Android phone that can share its Wi-Fi connection through USB.
- A **USB data cable**. A charge-only cable will not work.
- Permission to install software on the laptop.
- A completed campus Wi-Fi sign-in on **both** devices.

On the phone:

1. Join campus Wi-Fi and check a website opens.
2. **Turn mobile data OFF** for this campus-Wi-Fi setup. Otherwise, you might unknowingly use your mobile plan.
3. Plug the phone into the laptop.
4. Enable **USB tethering**. On Samsung: **Settings → Connections → Mobile Hotspot and Tethering → USB tethering**. Other phones may call it **Hotspot & tethering**.

Not every Android model or firmware shares Wi-Fi over USB. If it only works when mobile data is on, you have not established the campus-Wi-Fi path described here.

**Using Cloudflare WARP or another VPN?** Pause downloads before testing with the VPN disconnected: resumed traffic will be outside that VPN. WARP caused a conflict in the original Mac setup. NetMerge is not a VPN and does not provide VPN privacy. If a VPN is required for your activity, keep it enabled and do not assume this setup will aggregate traffic through it.

## Which software do I need?

| Computer | Phone's USB internet | Combine the connections |
| --- | --- | --- |
| Windows | Usually built in; sometimes a phone manufacturer's driver is needed | [NetMerge](https://github.com/net-merge/net-merge) |
| macOS | [TetherKitNext](https://github.com/AA-EION/TetherKitNext), macOS 14+ on Apple Silicon or Intel | [NetMerge](https://github.com/net-merge/net-merge) |
| Linux | Usually built in on desktop distributions; support depends on the kernel and phone | [NetMerge](https://github.com/net-merge/net-merge) |

TetherKitNext is a Mac tool. You normally do not need an equivalent app on Windows or Linux. These instructions cover an **Android phone**, not an iPhone.

## Windows

1. Complete the phone steps above. Open **Settings → Network & internet**. The USB connection usually appears as an Ethernet connection; keep laptop Wi-Fi connected too.
2. Before installing NetMerge, temporarily switch **laptop Wi-Fi off**. Open a new webpage. If it loads with the phone's mobile data off, USB is sharing the phone's Wi-Fi successfully. Turn laptop Wi-Fi back on.
3. Open the official [NetMerge releases page](https://github.com/net-merge/net-merge/releases/latest). Download **`net-merge-setup.exe`**, run it, and follow its prompts. It needs administrator permission.
4. Open NetMerge from the **Start menu**. Find its icon near the clock, including inside the **^** hidden-icons menu.
5. Keep **Use All Adapters** enabled. Confirm Wi-Fi and the phone's USB/Ethernet adapter both appear and have internet access.
6. Continue to [Check that both connections work](#check-that-both-connections-work).

If the USB adapter is missing, try a different data cable/USB port, then check Windows Update or your phone manufacturer's official driver instructions. Avoid downloading drivers from random driver websites.

For an unsigned-app warning, check the exact download against the official release and its current instructions before deciding whether to proceed. Do not disable antivirus to install it.

## macOS

### 1. Get USB tethering working

1. Download the stable **`.dmg`** from [TetherKitNext releases](https://github.com/AA-EION/TetherKitNext/releases).
2. Open it, drag **TetherKitNext** into **Applications**, and launch it.
3. Choose **Enable Background Component** and allow it in **System Settings → General → Login Items & Extensions** when prompted.
4. With USB tethering enabled on the phone, click **Connect** in TetherKitNext. Leave network configuration on automatic/DHCP.
5. Temporarily turn **Mac Wi-Fi off**, keeping phone Wi-Fi on and mobile data off. Open a new webpage to verify USB internet works. Restore Mac Wi-Fi.

A green “Connected” label proves the USB link is established; opening a fresh page verifies usable internet. A number such as “425 Mbps” describes the USB link, not your campus internet speed.

### 2. Install and open NetMerge

For the usual installed setup, open **Terminal**, paste this official installer command, and press Return:

```sh
curl -fsSL https://raw.githubusercontent.com/net-merge/net-merge/main/install.sh | sh
```

This downloads and runs the project's installer. It may ask for your Mac password and installs system components; it is **not** a folder-only installation. You can [read the installer](https://github.com/net-merge/net-merge/blob/main/install.sh) first. Password characters do not appear while typing in Terminal.

The installer should open the menu-bar app. If needed, launch it with:

```sh
net-merge tray
```

Once it works, the menu's **Start at Sign-In** option is an easy way to avoid manually launching it every day.

**Important order:** start NetMerge, then reconnect TetherKitNext if its connection drops. Starting or quitting NetMerge can disturb the Android USB network on macOS. Keep **Use All Adapters** enabled, and check that both Wi-Fi and USB appear.

Want a movable folder and a double-click launcher instead? Use the separate [portable Mac instructions](macos/README.md). Choose one installation method; do not run multiple copies together.

## Linux

These steps target a desktop distribution such as Ubuntu, Linux Mint or Fedora.

1. Enable phone USB tethering. Open your desktop's network settings. The phone usually appears as a **Wired / USB Ethernet** connection. Keep laptop Wi-Fi connected too.
2. Temporarily switch laptop Wi-Fi off and open a fresh webpage. Keep mobile data off on the phone. If it works, restore laptop Wi-Fi.
3. Install NetMerge using its official installer:

```sh
curl -fsSL https://raw.githubusercontent.com/net-merge/net-merge/main/install.sh | sh
```

This runs upstream code, may ask for administrator permission, and may add a package repository. [Inspect it here](https://github.com/net-merge/net-merge/blob/main/install.sh). Prefer manual package steps? See the [official installation guide](https://github.com/net-merge/net-merge#install).

4. If the tray does not open, run:

```sh
net-merge tray
```

5. Keep **Use All Adapters** enabled and check for Wi-Fi plus USB Ethernet.

GNOME may need the **AppIndicator and KStatusNotifierItem Support** extension to display the tray. Other desktops also need a compatible tray. An invisible icon alone does not prove the engine is stopped.

On distributions using NetworkManager, this read-only command lists network devices:

```sh
nmcli device status
```

If `nmcli` is not installed, use your desktop network settings. For a missing USB device, see [Debian's Android tethering guide](https://wiki.debian.org/AndroidTethering) or your distribution's documentation.

## Check that both connections work

Test in this order, pausing other transfers so the comparison is useful:

| Test | Laptop Wi-Fi | Phone USB | What it establishes |
| --- | --- | --- | --- |
| Wi-Fi alone, NetMerge stopped | On | Disconnected | Baseline laptop speed |
| USB alone, NetMerge stopped | Off | Connected | Baseline phone path, with phone mobile data still off |
| Combined, NetMerge running | On | Connected | Whether several simultaneous connections can use both |

For the combined test:

1. Check both adapters are online in NetMerge.
2. Start a **multi-connection** speed test, for example [Speedtest](https://www.speedtest.net/) in Multi mode if offered.
3. Watch both adapters during the test. Both should carry noticeable download traffic. They do not have to be equal.
4. Repeat a few times close together. Campus congestion can change quickly.

For a useful download test, try a well-seeded **Ubuntu torrent** from [Ubuntu's official alternative downloads](https://ubuntu.com/download/alternative-downloads), using a torrent client such as [qBittorrent](https://www.qbittorrent.org/download). Even this is not a guaranteed speed benchmark: peers, server capacity and network rules vary.

**Units matter:** 60 **Mbps** is 7.5 **MB/s** before overhead. A torrent showing 3 MB/s is about 24 Mbps. Applications reporting MiB/s use a slightly different unit.

## What gets faster?

| Activity | What to expect |
| --- | --- |
| One file downloaded over one connection | Uses one path; usually no doubled speed |
| Several files downloading at once | Can use both paths, but there is no guarantee of exactly one file per adapter |
| A download manager fetching different parts at once | Can use both when it opens multiple connections and the server allows range requests |
| Torrents | Multiple active peer connections can use both; speed still depends on what peers actually send |
| YouTube or other streaming | Plays normally; a single video does not automatically need or gain twice the speed |
| Browsing | Different connections may use different paths; normal pages may not feel much faster |
| Gaming | Does not halve ping or guarantee lower latency |

**What does “parts at once” mean?** Imagine a 1 GB file: a download manager requests bytes from the beginning and later portions simultaneously, then assembles them into the original file. The server must permit suitable partial requests. HTTP/2 or HTTP/3 can carry multiple requests over one connection, so multiple requests do not automatically mean multiple network paths.

Chrome's **Parallel downloading** experiment, when available at `chrome://flags/#enable-parallel-downloading`, may help eligible downloads after enabling it and relaunching. It is not a guarantee for every website. Safari does not automatically become a multi-path downloader just because NetMerge is running.

**Torrent basics:** a *peer* is another participant; a *seeder* is a peer with the complete file. Incomplete peers can upload pieces too. You need multiple useful connections and enough combined upload capacity from them — not merely a large seeder count. A fast speed test demonstrates available capacity to that test service, not what every torrent can deliver.

## Troubleshooting

| Symptom | First thing to try |
| --- | --- |
| Only one adapter appears | Stop NetMerge and verify each path separately before restarting it |
| USB says Connected but has no internet | Test with laptop Wi-Fi off, check phone Wi-Fi sign-in, mobile-data setting and cable |
| USB drops when NetMerge starts on Mac | Start NetMerge first; reconnect in TetherKitNext afterward |
| WARP/VPN on; traffic bypasses balancing | Pause transfers, disconnect the VPN only if appropriate, then retest; no VPN protection while disconnected |
| Paused / one connection | Restore the second usable connection; do not force merging to hide a failed path |
| Speedtest is fast but a torrent is slow | Compare another well-seeded torrent; check active peers, upload saturation and disk activity |
| GUI seems slower than the console | Compare under the same conditions; check adapter caps and Cool Down Phone, and ensure only one NetMerge engine is running |
| Phone path slows during long transfers | Check heat and any cooling/speed cap; let a hot phone cool instead of chasing maximum throughput |
| Website repeatedly asks you to log in | Pause merging for that site/session; some services dislike connections arriving from different public IPs |

On an installed macOS/Linux setup, these commands show status without changing network settings:

```sh
net-merge list
net-merge status
```

For a custom portable folder, use the executable in that folder and the same `-state-dir` used by the launcher when querying status. Do not post unredacted logs containing personal network details in a public issue.

## Stop or remove it

- Use the NetMerge menu to pause merging or **Quit**. Reconnect TetherKitNext if needed afterward.
- On Windows, uninstall through **Settings → Apps**.
- For installed macOS/Linux versions, follow [upstream uninstall instructions](https://github.com/net-merge/net-merge#uninstall) for the method you used.
- For the portable Mac version, follow [its removal steps](macos/README.md#stop-move-or-remove).
- To remove TetherKitNext, disable its background component in its Settings before removing the app.

## Project links and credits

- [NetMerge source, documentation and license](https://github.com/net-merge/net-merge) · [Downloads](https://github.com/net-merge/net-merge/releases/latest) · [Report a NetMerge bug](https://github.com/net-merge/net-merge/issues)
- [TetherKitNext source, documentation and license](https://github.com/AA-EION/TetherKitNext) · [Downloads](https://github.com/AA-EION/TetherKitNext/releases) · [Report a TetherKitNext bug](https://github.com/AA-EION/TetherKitNext/issues)
- [Samsung tethering help](https://www.samsung.com/in/support/mobile-devices/what-is-usb-tethering-in-samsung-smartphones/)
- [Debian Android tethering help](https://wiki.debian.org/AndroidTethering)

This is an independent community guide, not an official MAHE/iBus service or an official NetMerge/TetherKitNext distribution. The upstream developers built those applications; this repository supplies instructions and a small optional launcher, with no bundled third-party binaries.

The original Mac workflow was tried by the guide's author with a MacBook Pro M4 Pro and Samsung S24 FE. Windows/Linux instructions are based on upstream documentation, not a claim of hands-on testing on every device. Documentation checked **4 December 2026**; release names and UI can change.

Adding this guide to the campus website? See [UPLOAD.md](UPLOAD.md) and [the resource card](site-card/resource.json).
