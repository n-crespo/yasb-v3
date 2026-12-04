import QtQuick
import Yasb.Bar
import Yasb.Widgets as Builtin

// YASB's Bluetooth, centred in one button of the status group (no setting sizes it): theme.groupCell wide plus
// extraPadding on each side, and wider while a device's alias shows
Item {
  id: root

  required property BarBase bar
  readonly property int extraPadding: 1

  implicitWidth: inner.implicitWidth > 0 ? Math.max(bar.theme.groupCell + 2 * extraPadding, inner.implicitWidth) : 0
  implicitHeight: inner.implicitHeight

  Builtin.Bluetooth {
    id: inner

    bar: root.bar
    x: Math.round((root.width - width) / 2)
    height: root.height

    settings {
      label: "{device_name}"
      noDeviceLabel: ""
      deviceSeparator: ""
      // Fluent device glyphs (the ones YASB's Bluetooth popup uses): headphones, phone, speaker, mouse
      deviceAliases: ({
        "Nothing Ear (a)": "",
        "Nothing Ear (3a)": "",
        "iPhone": "",
        "HK Onyx Studio 6": "",
        "Zubin’s JBL 2": "",
        "Keychron M3": "",
        "Zubin’s Beats Pill": ""
      })
      // A filled dot (Fluent StatusCircleInner) while on; nothing while off; the device's alias while connected
      iconSize: 10
      onIcon: ""
      offIcon: ""
      connectedIcon: ""
      // Aliases are Fluent glyphs, which the bar's text font lacks. A device without an alias shows its name
      // in this font too, which has no letters, so give every device an alias.
      font.family: "Segoe Fluent Icons"
      font.pixelSize: 14
      popupAlignment: "right"
      // The icon follows textColor while on, and is the accent while connected
      textColor: theme.colors.accent
    }
  }
}
