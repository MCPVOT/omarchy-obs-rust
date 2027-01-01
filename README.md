# omarchy-obs-rust

Omarchy bar widget for **OBS-Studio-Rust** (the Rust OBS fork): shows `○ OBS` when idle and
`● REC` (urgent colour) while recording; click toggles recording via `~/.local/bin/obs-rec`
(obs-websocket). Part of [obs-rust-omarchy](https://github.com/MCPVOT/obs-rust-omarchy).

## Install

    omarchy plugin add https://github.com/MCPVOT/omarchy-obs-rust.git --enable --yes
    # or copy the folder:
    cp -r . ~/.config/omarchy/plugins/mcpvot.obs-rust
    omarchy bar put mcpvot.obs-rust --section right

## Needs

- `obs-rec`, `obs-ws` and the optional native Studio HUD binary `obs-studio-hud` in
  `~/.local/bin/` (built from the Rust CLI / `studio-app/` in `MCPVOT/obs-rust-omarchy`),
  with obs-websocket enabled in OBS-Studio-Rust (localhost, auth kept).
- `obs-rec` writes `${XDG_STATE_HOME:-~/.local/state}/obs-rust-omarchy/obs-rec.state`
  (`rec`/`idle`), which the widget watches via `FileView` using `Quickshell.env("HOME")` /
  `Quickshell.env("XDG_STATE_HOME")` — no hardcoded username, no timer, no background process.
  Override the binary paths with env vars:
  - `OBS_REC_BIN` — record toggle helper (default `~/.local/bin/obs-rec`)
  - `OBS_WS_BIN` — middle-click `repair` helper (default `~/.local/bin/obs-ws`)
  - `OBS_HUD_BIN` — right-click Studio HUD launcher (default `~/.local/bin/obs-studio-hud`)

  Clicks: left toggles recording, middle runs `obs-ws repair`, right launches the Studio HUD.
  Only `obs-rec` updates `obs-rec.state` — toggles from the HUD or an MCP agent do not rewrite
  it, so the REC dot can lag until the next `obs-rec` toggle.

## Files

- `manifest.json` — schemaVersion 1, id `mcpvot.obs-rust`, kind `bar-widget`
- `BarWidget.qml` — the widget (`WidgetButton`, `FileView`, `Translations`)
- `i18n/en.json` — tooltips

MIT licence. Validated with `omarchy plugin validate` and rendered with
`omarchy agent look plugin`.
