import QtQuick
import Yasb.Themes

// Port of styles.css: black bar, Aptos 12px semibold, tight letter spacing, dark popups.
Theme {
    // Buttons in the status group (Bluetooth, Network, Memory, each tray icon and the chevron): the padding on
    // each side of the 14px icon. Every button is 14 + 2 * this wide; layouts/flat.qml and widgets/{Bluetooth,
    // Network,Memory,Systray} all read it from here.
    property int groupButtonPadding: 3
    readonly property int groupCell: 14 + 2 * groupButtonPadding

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
        font.pixelSize: 13
        font.weight: Font.DemiBold
        font.letterSpacing: -0.6
        iconFont.family: "Segoe Fluent Icons"
        iconFont.pixelSize: 16
    }

    popup {
        background: Qt.rgba(32 / 255, 32 / 255, 32 / 255, 0.6)
        border: Qt.alpha("#FFFFFF", 0.08)
        radius: 8
        gap: 6
        font.family: "Aptos"
    }

    menu {
        background: Qt.rgba(32 / 255, 32 / 255, 32 / 255, 0.95)
        border: Qt.alpha("#FFFFFF", 0.08)
        radius: 8
        font.family: "Aptos"
        font.pixelSize: 12
        font.weight: Font.DemiBold
    }
}
