import Yasb.Widgets

// YASB's Volume with its settings; change any value here
Volume {
  settings {
    label: "{level}"
    mutedText: "0%"
    beepOnRelease: false
    iconSize: 14
    // The unlit waves, dark enough that the lit ones show the level
    iconTrackColor: theme.mutedTrack
    appsExpanded: true
    textColor: theme.mutedText
  }
}
