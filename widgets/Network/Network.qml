import QtQuick
import Yasb.Bar
import Yasb.Widgets as Builtin

// Sized as one cell of the status group (layouts/flat.qml), with the built-in widget centred in it
Item {
    id: root

    required property BarBase bar
    // From the theme's groupButtonPadding (themes/mine.qml)
    readonly property int cell: root.bar.theme.groupCell ?? 18
    // Hardcoded nudge (px, + is down) so the icon sits on the bar's centre line
    readonly property real iconOffset: 0

    implicitWidth: inner.implicitWidth > 0 ? Math.max(cell, inner.implicitWidth) : 0
    implicitHeight: inner.implicitHeight

    Builtin.Network {
        id: inner

        bar: root.bar
        x: Math.round((root.width - width) / 2)
        y: root.iconOffset
        height: root.height

        settings {
            // v2 wifi widget: icon only, name on toggle
            label: ""
            alternateLabel: "{name}"
            iconSize: 13
            iconFont.family: "JetBrainsMono NFP"
            wifiIcons: ["󰤟", "󰤢", "󰤥", "󰤨"]
            disconnectedIcon: "󰤯"
            ethernetIcon: "󰈁"
            otherIcon: "󰖂"
            noInternetIcon: "󰀦"
            textColor: "#555555"
        }
    }
}
