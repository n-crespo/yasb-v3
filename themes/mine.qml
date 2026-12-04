import QtQuick
import Yasb.Themes

// Black bar, Aptos semibold with tight letter spacing, dark see-through popups.
Theme {
  // Dim text and icons on the bar, and the dimmer unlit part of the volume and memory icons
  property color mutedText: "#555555"
  property color mutedTrack: "#262626"
  // The width of each button in the status group. It matches YASB's tray buttons (a 14px icon with 4px on each
  // side, which the Systray has no setting for); layouts/flat.qml and widgets/{Bluetooth,Network,Memory} use it.
  readonly property int groupCell: 16

  colors {
    text: "#FFFFFF"
    textSecondary: Qt.alpha("#FFFFFF", 0.773)
    textTertiary: Qt.alpha("#FFFFFF", 0.5)
    background: "#0F0F0F"
    border: Qt.alpha("#FFFFFF", 0.08)
    hover: "#1E1E1E"
    selected: "#252525"
    accent: "#4CC2FF"
    success: "#39C559"
    warning: "#FFCE08"
    critical: "#D7474B"
  }

  bar {
    background: "#000000"
    border: "#000000"
    font.family: "Aptos"
    font.weight: Font.DemiBold
    font.letterSpacing: -0.6
  }

  // popups that show more info on left click
  popup {
    background: Qt.rgba(32 / 255, 32 / 255, 32 / 255, 0.6)
    border: Qt.alpha("#FFFFFF", 0.08)
    gap: 6
    font.family: "Aptos"
  }

  // right click menu
  menu {
    background: Qt.rgba(32 / 255, 32 / 255, 32 / 255)
    border: Qt.alpha("#FFFFFF", 0.08)
    font.family: "Aptos"
    font.pixelSize: 12
    font.weight: Font.DemiBold
  }
}
