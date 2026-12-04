import QtQuick
import Yasb.Bar
import Yasb.Widgets as Builtin

// Sized as one cell of the status group (layouts/flat.qml), with the built-in widget centred in it.
// On the bar it draws a ring whose circumference fills with memory usage (v2 had a progress bar here); right-click
// still switches to the alternate label, which replaces the ring.
Item {
    id: root

    required property BarBase bar
    // From the theme's groupButtonPadding (themes/mine.qml)
    readonly property int cell: root.bar.theme.groupCell ?? 18
    // Hardcoded nudge (px, + is down) so the ring sits on the bar's centre line
    readonly property real iconOffset: 0

    // The ring: its size, line width, the colour of the used part, and of the rest of the circle
    readonly property int ringSize: 14
    readonly property real ringWidth: 2
    readonly property color ringColor: "#555555"
    readonly property color ringTrackColor: "#262626"

    readonly property real percent: inner.history.length ? inner.history[inner.history.length - 1] : 0
    // The widget has text to show: the alternate label, after a right-click
    readonly property bool showsText: inner.text !== ""

    implicitWidth: showsText ? Math.max(cell, inner.implicitWidth) : cell
    implicitHeight: inner.implicitHeight

    Builtin.Memory {
        id: inner

        bar: root.bar
        // As wide as the cell while only the ring shows, so clicks anywhere in it reach the widget
        width: root.showsText ? implicitWidth : root.width
        x: Math.round((root.width - width) / 2)
        y: root.iconOffset
        height: root.height

        settings {
            // No text and no glyph on the bar: the ring below takes their place
            label: ""
            alternateLabel: "{virtual_mem_used}"
            icon: ""
            updateInterval: 3000
            graphGrid: true
            textColor: "#555555"
        }
    }

    Canvas {
        id: ring

        visible: !root.showsText
        width: root.ringSize
        height: root.ringSize
        x: Math.round((root.width - width) / 2)
        y: Math.round((root.height - height) / 2 + root.iconOffset)

        onPaint: {
            const ctx = getContext("2d")
            const c = width / 2
            const r = c - root.ringWidth / 2
            ctx.reset()
            ctx.lineWidth = root.ringWidth
            ctx.lineCap = "round"
            // The whole circle, dim
            ctx.strokeStyle = root.ringTrackColor
            ctx.beginPath()
            ctx.arc(c, c, r, 0, 2 * Math.PI)
            ctx.stroke()
            // The used part, clockwise from 12 o'clock
            const fraction = Math.max(0, Math.min(1, root.percent / 100))
            if (fraction > 0) {
                const start = -Math.PI / 2
                ctx.strokeStyle = root.ringColor
                ctx.beginPath()
                ctx.arc(c, c, r, start, start + fraction * 2 * Math.PI)
                ctx.stroke()
            }
        }

        Connections {
            target: root
            function onPercentChanged() { ring.requestPaint() }
            function onRingColorChanged() { ring.requestPaint() }
            function onRingTrackColorChanged() { ring.requestPaint() }
        }
    }
}
