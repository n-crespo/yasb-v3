import QtQuick
import Yasb.Bar
import Yasb.Widgets as Builtin

// Sized as one cell of the status group (layouts/flat.qml), with the built-in widget centred in it
Item {
    id: root

    required property BarBase bar
    // Extra padding on each side for this button only, on top of the theme's groupButtonPadding
    readonly property int extraPadding: 1
    // From the theme's groupButtonPadding (themes/mine.qml), plus extraPadding on both sides
    readonly property int cell: (root.bar.theme.groupCell ?? 18) + 2 * extraPadding
    // Hardcoded nudge (px, + is down) so the icon sits on the bar's centre line
    readonly property real iconOffset: 0

    // Wider than a cell while a device's name or alias shows
    implicitWidth: inner.implicitWidth > 0 ? Math.max(cell, inner.implicitWidth) : 0
    implicitHeight: inner.implicitHeight

    Builtin.Bluetooth {
        id: inner

        bar: root.bar
        x: Math.round((root.width - width) / 2)
        y: root.iconOffset
        height: root.height

        settings {
            label: "{device_name}"
            alternateLabel: "{device_name}"
            noDeviceLabel: ""
            deviceSeparator: ""
            tooltip: true
            deviceAliases: ({
                "Nothing Ear (a)": "󱡏",
                "Nothing Ear (3a)": "󱡏",
                "iPhone": "",
                "HK Onyx Studio 6": "󰓃",
                "Zubin’s JBL 2": "󰴸",
                "Keychron M3": "󰍽",
                "Zubin’s Beats Pill": "󰴸"
            })
            iconSize: 14
            onIcon: ""
            offIcon: ""
            connectedIcon: ""
            iconFont.family: "JetBrainsMono NFP"
            popupAlignment: "right"
            textColor: "#4CC2FF"
            onColor: "#4CC2FF"
            connectedColor: "#4CC2FF"
        }
    }
}
