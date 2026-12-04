import QtQuick
import Yasb.Widgets

// YASB's Clock with its settings; change any value here
Clock {
    settings {
        // v2: "%a %b %d, %#I:%M %p" (strftime) -> Qt date format
        format: "ddd MMM d, h:mm AP"
        alternateFormat: "dddd MMMM d yyyy, h:mm:ss AP"
    }

    // v2 (.clock-widget): grey text that turns white on hover. Set here, not with popupTextColor, so the
    // calendar keeps the theme's text colour.
    color: clockHover.hovered ? "#FFFFFF" : "#555555"

    HoverHandler {
        id: clockHover
    }
}
