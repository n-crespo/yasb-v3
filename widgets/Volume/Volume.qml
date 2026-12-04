import Yasb.Widgets

// YASB's Volume with its settings; change any value here
Volume {
    settings {
        label: "{level}"
        mutedText: "0%"
        beepOnRelease: false
        // YASB's own Fluent speaker icons, with the faint full-volume waves behind
        iconSize: 14
        showApps: true
        appsExpanded: true
        textColor: "#555555"
    }
}
