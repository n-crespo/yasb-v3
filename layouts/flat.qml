import QtQuick
import Yasb.Bar

// A full-width bar with square corners. Widgets sit edge to edge, each with widgetPadding on both sides, and the
// widget under the pointer gets a highlight over itself and its padding. The status slot is one button group:
// its widgets sit in cells with no gap and padding only around the group, and the highlight covers just the
// button under the pointer.
//
// Slots for config.yaml: left, center, and on the right, in order: right, status, end.
BarBase {
  id: bar

  // Each widget's padding on either side; the gap between two widgets is twice this
  readonly property int widgetPadding: 6
  // Widgets that draw their own hover highlight
  readonly property var noHighlight: ["glazewmworkspaces", "systray"]
  // The widget's Loader under the pointer, or null, and the padding its highlight covers on each side
  property Item hoveredItem: null
  property int hoveredPadding: widgetPadding

  color: theme.bar.background
  radius: 0
  padding: widgetPadding
  spacing: 2 * widgetPadding

  function updateHover(point: point) {
    // Most moves stay on the same widget
    if (hoveredItem && covers(hoveredItem, point, hoveredPadding))
      return
    for (const slot of bar.slots) {
      const pad = slot === statusSlot ? 0 : bar.widgetPadding
      for (const item of slot.content.children) {
        // Only the widgets' Loaders, not the Repeater beside them
        if (item.modelData === undefined || !item.visible || item.width <= 0)
          continue
        if (bar.noHighlight.includes(String(item.modelData.name).toLowerCase()))
          continue
        if (covers(item, point, pad)) {
          bar.hoveredPadding = pad
          bar.hoveredItem = item
          return
        }
      }
    }
    bar.hoveredItem = null
  }

  // Whether the point is on the item or within pad of its sides
  function covers(item: Item, point: point, pad: int): bool {
    const local = hover.parent.mapToItem(item, point.x, point.y)
    return local.x >= -pad && local.x < item.width + pad && local.y >= 0 && local.y < item.height
  }

  WidgetSlot {
    name: "left"
    alignment: "left"
    // Flush with the screen edge, without the bar's padding
    x: -bar.padding
    width: implicitWidth
    height: parent.height
  }

  WidgetSlot {
    name: "center"
    alignment: "center"
    x: Math.round((parent.width - width) / 2)
    width: implicitWidth
    height: parent.height
  }

  Row {
    anchors.right: parent.right
    height: parent.height
    spacing: bar.spacing

    // Each hidden while empty, so it leaves no gap
    WidgetSlot {
      name: "right"
      alignment: "right"
      width: implicitWidth
      height: parent.height
      visible: contentLength > 0
    }

    WidgetSlot {
      id: statusSlot

      name: "status"
      alignment: "right"
      spacing: 0
      width: implicitWidth
      height: parent.height
      visible: contentLength > 0
    }

    WidgetSlot {
      name: "end"
      alignment: "right"
      width: implicitWidth
      height: parent.height
      visible: contentLength > 0
    }
  }

  // Passive: widgets keep their own hover and clicks
  HoverHandler {
    id: hover

    onPointChanged: if (hovered) bar.updateHover(point.position)
    onHoveredChanged: if (!hovered) bar.hoveredItem = null
  }

  Rectangle {
    parent: bar.background
    readonly property point origin: bar.hoveredItem
      ? bar.hoveredItem.mapToItem(bar.background, 0, 0)
      : Qt.point(0, 0)

    visible: bar.hoveredItem !== null
    x: origin.x - bar.hoveredPadding
    y: 0
    width: bar.hoveredItem ? bar.hoveredItem.width + 2 * bar.hoveredPadding : 0
    height: parent.height
    radius: 3
    color: bar.theme.colors.hover
  }
}
