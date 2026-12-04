import Yasb.Widgets

// YASB's Volume with its settings; change any value here
Volume {
    settings {
        label: "{level}"
        mutedText: "0%"
        beepOnRelease: false
        icons: ["󰸈", "󰖀", "󰖀", "󰕾", "󰕾"]
        mutedIcon: "󰸈"
        iconSize: 14
        iconFont.family: "JetBrainsMono NFP"
        // Nerd glyphs don't layer like Fluent's speaker waves; hide the faint full-volume track
        iconTrackColor: "transparent"
        showApps: true
        appsExpanded: true
        textColor: "#555555"
    }
}
