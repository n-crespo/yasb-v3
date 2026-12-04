import QtQuick
import Yasb.Bar
import Yasb.Widgets as Builtin

// YASB's Systray with its settings. Each pinned icon and the chevron are one cell of the status group
// (layouts/flat.qml), matching widgets/{Bluetooth,Network,Memory}.
//
// The built-in widget gives tray icons and the chevron 4px on each side, with no setting for it, so the code
// below sets it on them directly. It looks for them by YASB's internal names, so a YASB update may stop it
// working; the icons then just go back to 22px.
Item {
    id: root

    required property BarBase bar
    // The width of each button: the 14px icon plus this padding on both sides; set in the theme
    // (groupButtonPadding in themes/mine.qml)
    readonly property int buttonPadding: root.bar.theme.groupButtonPadding ?? 2
    // Hardcoded nudge (px, + is down) for the pinned tray icons, which sit a little high; the chevron isn't moved
    readonly property real trayIconOffset: 0

    implicitWidth: inner.implicitWidth
    implicitHeight: inner.implicitHeight

    Builtin.Systray {
        id: inner

        bar: root.bar
        width: root.width
        height: root.height

        settings {
            // Empty labels: v3 draws its own chevron in the icon font
            labelCollapsed: ""
            labelExpanded: ""
            labelPosition: "right"
            iconSize: 14
            pinModifier: "alt"
            useHook: true
            showBattery: false
            showVolume: false
            showNetwork: false
            popupAlignment: "center"
            textColor: "#555555"
        }
    }

    Translate {
        id: nudge

        y: root.trayIconOffset
    }

    // Every item under item that matches, depth first. The popup is its own window, so its icons aren't found.
    function findAll(item: Item, matches: var, found: var): var {
        for (const child of item.children) {
            if (matches(child))
                found.push(child)
            findAll(child, matches, found)
        }
        return found
    }

    function apply() {
        const cell = inner.settings.iconSize + 2 * root.buttonPadding
        // The tray icons on the bar, and the row that holds them
        for (const icon of findAll(inner, item => item.objectName === "trayIcon", [])) {
            if (icon.padding !== root.buttonPadding)
                icon.padding = root.buttonPadding
            if (icon.parent && icon.parent.flow !== undefined && icon.parent.transform.length === 0)
                icon.parent.transform = [nudge]
        }
        // The chevron button
        for (const toggle of findAll(inner, item => item.showsLabel !== undefined, [])) {
            if (!toggle.showsLabel && toggle.width !== cell)
                toggle.width = cell
        }
    }

    // Icons come and go as apps start and quit, so check now and then; nothing changes once they're set
    Timer {
        interval: 1000
        repeat: true
        running: true
        triggeredOnStart: true
        onTriggered: root.apply()
    }
}
