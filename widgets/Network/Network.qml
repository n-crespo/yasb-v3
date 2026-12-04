import QtQuick
import Yasb.Bar
import Yasb.Widgets as Builtin

// YASB's Network, centred in one theme.groupCell-wide button of the status group (no setting sizes it)
Item {
  id: root

  required property BarBase bar

  implicitWidth: inner.implicitWidth > 0 ? Math.max(bar.theme.groupCell, inner.implicitWidth) : 0
  implicitHeight: inner.implicitHeight

  Builtin.Network {
    id: inner

    bar: root.bar
    x: Math.round((root.width - width) / 2)
    height: root.height

    settings {
      iconSize: 14
      textColor: theme.mutedText
    }
  }
}
