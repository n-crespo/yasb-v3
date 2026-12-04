import QtQuick
import Yasb.Widgets

// YASB's Clock with its settings; change any value here
Clock {
  color: theme.mutedText
  settings {
    format: "ddd MMM d, h:mm AP"
    alternateFormat: "dddd MMMM d yyyy, h:mm:ss AP"
  }
}
