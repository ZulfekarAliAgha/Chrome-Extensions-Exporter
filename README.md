# 🧩 Chrome Extensions Exporter by Zulali

Recover, export, merge, audit, and sort Chrome extensions from
local backups or your live profile into a clean HTML launchpad.

---

## 📋 Overview

Chrome Extensions Exporter automates managing large Chrome
extension collections across machines and profiles. It extracts
active extension files, removes duplicate older versions, renames
cryptic 32-character ID folders to readable names, and builds an
HTML launchpad for store recovery or sideloading.

---

## ✨ Features

- **⚡ Profile Merging:** Combines Extensions_1 (or Extensions) and
  optional Extensions_2 from the script folder into one output
  folder.
- **🧠 Live Fallback:** Audits your live Default Chrome Extensions
  folder when Extensions_1 and Extensions are not found.
- **⚖️ Version Auditing:** Compares duplicate extensions across both
  sources and keeps only the newest version.
- **🏷️ Readable Renaming:** Reads manifest.json and locale files to
  replace 32-character IDs with real names, adding _1 or _2 and
  _d when two different extensions share a name.
- **🖥️ Dashboard Output:** Builds a dated HTML report with source
  count, winner origin, version badges, copyable IDs, sequential
  numbering, View in Store, and Search in Store buttons.

---

## ⚙️ How It Works

1. **🔍 Deep Scan:** Reads Extensions_1 (or Extensions) and optional
   Extensions_2 in the script folder, or falls back to
   `C:\Users\<User>\AppData\Local\Google\Chrome\User Data\Default\Extensions`.
2. **📂 Structure Flattening:** Extracts active extension files from
   the newest version subfolder into Chrome Extensions Exporter.
3. **⚖️ Version Audit:** Compares version strings for matching
   extensions and keeps the newest build.
4. **🏷️ Name Resolution:** Parses manifest.json and locale messages to
   name each folder clearly without overwriting collisions.
5. **🖥️ Launchpad Build:** Generates
   `Chrome_Extensions_Exporter_<dd_MM_yyyy>.html` inside the output
   folder and opens it automatically.

---

## 📦 Contents

- 📄 `Exporter.cmd` (console launcher and exit status handler)
- 📄 `Engine.ps1` (extension scan, merge, rename, and HTML builder)
- 📄 `LICENSE.txt` (separate MIT license file)
- 📄 `Readme.txt` (this documentation file)

---

## ▶️ Usage

1. 🛑 Close Chrome completely before auditing your live Default
   profile so files are not locked.
2. 📂 Optional: Copy raw extension ID backup folders into the same
   folder as `Exporter.cmd` named `Extensions_1` (or `Extensions`) and
   `Extensions_2` to merge a second profile.
3. ▶️ Keep `Exporter.cmd` and `Engine.ps1` in the same folder and run
   `Exporter.cmd` (auto-elevates to Administrator).
4. 🖥️ Use the opened `Chrome_Extensions_Exporter_<dd_MM_yyyy>.html`
   file to click **View in Store**, **Search in Store**, or drag local
   folders onto `chrome://extensions` with **Developer Mode** enabled.
5. 🔓 Optional Manifest V2 bypass for Chrome 144+:
   - **🛡️ Registry policy (system-wide, recommended, run in PowerShell as Administrator):**
     ```powershell
     $path = "HKLM:\SOFTWARE\Policies\Google\Chrome"
     if (!(Test-Path $path)) { New-Item -Path $path -Force }
     New-ItemProperty -Path $path -Name "ExtensionManifestV2Availability" -Value 2 -PropertyType DWORD -Force
     ```
   - **🔗 Shortcut flag (per-shortcut, non-Admin, append after quotes in Target):**
     ```text
     --enable-features=AllowLegacyMV2Extensions
     ```
6. 🧹 **Cleanup:** Delete the Chrome Extensions Exporter output folder
   when finished, and remove `ExtensionManifestV2Availability` or
   `--enable-features=AllowLegacyMV2Extensions` if no longer needed.

---

## 💻 Requirements

- 🪟 Windows 10 or Windows 11
- 💻 Windows PowerShell
- 🌐 Google Chrome (Chrome 144+ needs the policy or flag above
  for legacy Manifest V2 extensions)
- 🛡️ Administrator privileges (`Exporter.cmd` auto-elevates)

---

## 📌 Notes

- **⚠️ All-or-nothing fallback:** If `Extensions_1` and `Extensions` are
  not found in the script folder, the script audits your live
  Default Chrome profile instead.
- 💡 Using both the Registry policy and the shortcut flag prevents
  policy blocks and engine warnings together in Chrome 144+.
- 📜 License terms are kept separately in `LICENSE.txt`.

---

## 🛠️ Troubleshooting

- **🔧 Files locked during live scan:** Close all Chrome windows and
  background processes before running `Exporter.cmd`.
- **🔧 Dead Store link (404):** Click **Search in Store** to find a
  replacement by name, or sideload the recovered local folder.
- **🔧 Folder link blocked by Chrome:** Open the Chrome Extensions
  Exporter folder manually and drag the extension folder onto
  `chrome://extensions`.
- **🔧 Non-zero exit message:** Check the reported exit code from
  `Export failed with exit code <code>.` and confirm `Engine.ps1` is
  in the same folder as `Exporter.cmd`.

---

## ⚠️ Disclaimer

All materials provided here are offered **"as is"**, without warranty of any kind, express or implied, under the terms of the included MIT License.

- **Use at Your Own Risk:** Using or applying any of these materials may alter files, settings, or behavior. Always back up your important data and review documentation before use.
- **Limitation of Liability:** The author (Zulali) shall not be held liable for any data loss, damages, disruptions, or unintended consequences resulting from the use, misuse, or inability to use these materials.
- **No Affiliation:** All projects provided here are independent creations and are not affiliated with, endorsed by, or sponsored by any third parties.
- **Trademarks & Third-Party Components:** All product names, logos, and brands are property of their respective owners. Any bundled or referenced third-party components remain subject to their own respective licenses. Users are solely responsible for complying with all applicable third-party terms.

---

## 🏷️ About

```text
===================================================================
                   _____ _____ __    _____ __    __
                  |__   |  |  |  |  |  _  |  |  |  |
                  |   __|  |  |  |__|     |  |__|  |
                  |_____|_____|_____|__|__|_____|__|

PROJECT: Chrome Extensions Exporter
VERSION: v0.79 by Zulali 12/12/2026
===================================================================
```

### 📝 Changelog

- v0.79 (12/12/2026): Initial baseline release.

---

## 🖥️ Screenshots

![](./Chrome%20Extensions%20Exporter%20v0.79%20%5BExporter%5D.png)

> **1. Start Prompt (`Exporter.cmd`):** Detects the active target directory (`Extensions_1` / `Extensions_2` or live Chrome profile) and prompts for confirmation before starting the export.

<br>

![](./Chrome%20Extensions%20Exporter%20v0.79%20%5BExporter%5D%20Success.png)

> **2. Completed (`Exporter.cmd`):** Displays live saving progress for all audited extensions, generates the dated HTML launchpad, and confirms `Export completed successfully.`

<br>

![](./Chrome_Extensions_Exporter_12_12_2026.html.png)

> **3. Generated HTML Launchpad (`Chrome_Extensions_Exporter_<dd_MM_yyyy>.html`):** Opens the interactive dashboard displaying source counts, winner origin badges, version tags, copyable IDs, and one-click Chrome Web Store links.
