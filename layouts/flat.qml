import QtQml
import QtQuick
import Yasb.Bar

// Full-width black bar with square corners and no border line.
// v2 look: widgets have no margin between them, but each has 6px of padding on each side (a 12px gap = 6 + 6),
// and the widget under the pointer gets a highlight that fills its padding (v2: .widget:hover).
// The widgets of a grouped slot (v2: button_grouper) sit edge to edge, each button an 18px cell that already holds
// its own padding: the 6px padding goes around the group, and the highlight covers just the button under the
// pointer. The Systray draws its own per-button highlight, so it's left out here.
//
// Slots for config.yaml: left, center, and on the right, in order: right, status (grouped), end.
BarBase {
    id: bar

    // Each widget's padding on either side; the gap between two widgets is twice this
    readonly property int widgetPadding: 6
    // The gap between two widgets inside a group; 0, as each button there is its own 18px cell
    // (the tray icons and the chevron are made 18px each in widgets/Systray, and widgets/{Bluetooth,Network,Memory} are sized to match)
    readonly property int groupSpacing: 0
    // The width of each button in a group, from the theme's groupButtonPadding (themes/mine.qml)
    readonly property int groupCell: theme.groupCell ?? 18
    // Slots whose widgets show as one widget
    readonly property var groupSlots: ["status"]
    // Widgets that draw their own hover: GlazeWM (v2's CSS left it without the shared highlight) and the Systray
    // (each tray icon and the chevron highlight themselves)
    readonly property var noHighlight: ["glazewmworkspaces", "systray"]
    // The widget's Loader under the pointer, or null
    property Item hoveredItem: null
    // The padding the highlight adds on each side of hoveredItem: none for a button in a group
    property int hoveredPadding: widgetPadding

    color: theme.bar.background
    radius: 0
    padding: widgetPadding
    spacing: 2 * widgetPadding

    function updateHover(point: point) {
        for (const slot of bar.slots) {
            const pad = bar.groupSlots.includes(slot.name) ? 0 : bar.widgetPadding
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
        // Flush with the screen edge, without the bar's padding (v2: .glazewm-workspaces { padding-left: unset })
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

        WidgetSlot {
            name: "right"
            alignment: "right"
            width: implicitWidth
            height: parent.height
            // Hidden while empty, so it leaves no gap
            visible: contentLength > 0
        }

        WidgetSlot {
            id: statusSlot
            name: "status"
            alignment: "right"
            spacing: bar.groupSpacing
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

    // DEBUG: a red outline around every 18px cell of the group; each button should sit centred in one.
    // Set to false to hide.
    readonly property bool debugOutlines: false

    Item {
        id: debugGrid

        // On the slot, not its row of widgets, so the row doesn't lay it out
        parent: statusSlot
        x: statusSlot.contentStart
        visible: bar.debugOutlines
        z: 1000
        width: statusSlot.contentLength
        height: parent.height

        Repeater {
            model: bar.debugOutlines ? Math.round(statusSlot.contentLength / bar.groupCell) : 0

            delegate: Rectangle {
                required property int index

                x: index * bar.groupCell
                width: bar.groupCell
                height: debugGrid.height
                color: "transparent"
                border.width: 1
                border.color: "red"
            }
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
