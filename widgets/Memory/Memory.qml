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
    readonly property real iconOffset: 1

    implicitWidth: inner.implicitWidth > 0 ? Math.max(cell, inner.implicitWidth) : 0
    implicitHeight: inner.implicitHeight

    Builtin.Memory {
        id: inner

        bar: root.bar
        x: Math.round((root.width - width) / 2)
        y: root.iconOffset
        height: root.height

        settings {
            // No text on the bar: the icon is a circle that fills with memory usage (v2 had a progress bar here)
            label: ""
            alternateLabel: "{virtual_mem_used}"
            updateInterval: 3000
            // Nerd Font circle: empty outline at 0%, then circle_slice_1..8 (U+F0A9E..U+F0AA5) in eighths
            icon: {
                const h = inner.history
                const percent = h.length ? h[h.length - 1] : 0
                const step = Math.max(0, Math.min(8, Math.round(percent / 12.5)))
                return step === 0 ? String.fromCodePoint(0xF0766) : String.fromCodePoint(0xF0A9E + step - 1)
            }
            iconSize: 17
            iconFont.family: "JetBrainsMono NFP"
            graphGrid: true
            textColor: "#555555"
        }
    }
}
