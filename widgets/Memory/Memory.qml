import QtQuick
import QtQuick.Shapes
import Yasb.Bar
import Yasb.Widgets as Builtin

// YASB's Memory in one theme.groupCell-wide button of the status group (no setting sizes it). On the bar it
// draws a ring whose circumference fills with memory usage (no setting draws one); right-click still switches to
// the alternate label, which replaces the ring.
Item {
  id: root

  required property BarBase bar

  // The ring's size and line width
  readonly property int ringSize: 14
  readonly property real ringWidth: 2
  readonly property real radius: (ringSize - ringWidth) / 2

  // The latest reading; the widget exposes its last 60 readings, not the current one alone
  readonly property real percent: {
    const h = inner.history
    return h.length ? h[h.length - 1] : 0
  }
  // The widget has text to show: the alternate label, after a right-click
  readonly property bool showsText: inner.text !== ""

  implicitWidth: showsText ? Math.max(bar.theme.groupCell, inner.implicitWidth) : bar.theme.groupCell
  implicitHeight: inner.implicitHeight

  Builtin.Memory {
    id: inner

    bar: root.bar
    // As wide as the button while only the ring shows, so clicks anywhere in it reach the widget
    width: root.showsText ? implicitWidth : root.width
    x: Math.round((root.width - width) / 2)
    height: root.height

    settings {
      // No text and no glyph on the bar: the ring below takes their place
      label: ""
      alternateLabel: "{virtual_mem_used}"
      icon: ""
      updateInterval: 3000
      textColor: theme.mutedText
    }
  }

  Shape {
    visible: !root.showsText
    width: root.ringSize
    height: root.ringSize
    x: Math.round((root.width - width) / 2)
    y: Math.round((root.height - height) / 2)
    preferredRendererType: Shape.CurveRenderer

    // The whole circle, dim
    ShapePath {
      strokeColor: root.bar.theme.mutedTrack
      strokeWidth: root.ringWidth
      fillColor: "transparent"

      PathAngleArc {
        centerX: root.ringSize / 2
        centerY: root.ringSize / 2
        radiusX: root.radius
        radiusY: root.radius
        startAngle: 0
        sweepAngle: 360
      }
    }

    // The used part, clockwise from 12 o'clock
    ShapePath {
      strokeColor: root.bar.theme.mutedText
      strokeWidth: root.ringWidth
      fillColor: "transparent"
      capStyle: ShapePath.RoundCap

      PathAngleArc {
        centerX: root.ringSize / 2
        centerY: root.ringSize / 2
        radiusX: root.radius
        radiusY: root.radius
        startAngle: -90
        sweepAngle: 360 * Math.max(0, Math.min(1, root.percent / 100))
      }
    }
  }
}
