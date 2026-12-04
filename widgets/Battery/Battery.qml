import Yasb.Widgets

// YASB's Battery with its settings; change any value here
Battery {
  settings {
    alternateLabel: "{time_remaining}"
    timeRemainingNatural: true
    lowThreshold: 30
    mediumThreshold: 70
    highThreshold: 90
    blinkCharging: false
    iconSize: 20
    chargingColor: theme.colors.success
  }
}
