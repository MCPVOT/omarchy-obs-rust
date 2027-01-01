import QtQuick
import qs.Commons
import qs.Ui
import Quickshell
import Quickshell.Io

// OBS Rust — Omarchy bar indicator for OBS-Studio-Rust.
// Left click: start/stop recording via ~/.local/bin/obs-rec (which writes the state
// file this widget watches). The widget itself spawns nothing and runs no timer.
BarWidget {
  id: root
  moduleName: "mcpvot.obs-rust"
  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  readonly property string homeDir: Quickshell.env("HOME")
  readonly property string stateHome: Quickshell.env("XDG_STATE_HOME") || (homeDir + "/.local/state")
  readonly property string statePath: stateHome + "/obs-rust-omarchy/obs-rec.state"
  readonly property string recBin: Quickshell.env("OBS_REC_BIN") || (homeDir + "/.local/bin/obs-rec")
  readonly property string wsBin: Quickshell.env("OBS_WS_BIN") || (homeDir + "/.local/bin/obs-ws")
  readonly property string hudBin: Quickshell.env("OBS_HUD_BIN") || (homeDir + "/.local/bin/obs-studio-hud")

  property bool recording: false

  Translations { id: strings; directory: Qt.resolvedUrl("i18n") }

  FileView {
    id: stateFile
    path: root.statePath
    watchChanges: true
    printErrors: false
    onFileChanged: reload()
    onLoaded: root.recording = String(text()).trim().indexOf("rec") === 0
    onLoadFailed: root.recording = false
  }

  WidgetButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: root.recording ? "● REC" : "○ OBS"
    active: root.recording
    tooltipText: root.recording ? strings.t("tooltip.recording") : strings.t("tooltip.idle")
    onPressed: function(mouseButton) {
      if (mouseButton === Qt.RightButton) {
        root.bar.run(root.hudBin)
      } else if (mouseButton === Qt.MiddleButton) {
        root.bar.run(root.wsBin + " repair")
      } else {
        root.bar.run(root.recBin)
      }
    }
  }
}