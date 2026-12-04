import QtQuick
import Yasb.Widgets

// YASB's Clock with its settings; change any value here
Clock {
  settings {
    format: "ddd MMM d, h:mm AP"
    alternateFormat: "dddd MMMM d yyyy, h:mm:ss AP"
  }

  // Dim text that turns bright on hover. Clock has no setting for its text colour on the bar (it reuses
  // popupTextColor, which would also dim the calendar), so it's set on the widget itself.
  color: clockHover.hovered ? theme.colors.text : theme.mutedText

  HoverHandler {
    id: clockHover
  }
}
