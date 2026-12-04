import Yasb.Widgets

// YASB's Battery with its settings; change any value here
Battery {
    settings {
        label: "{percent}%"
        alternateLabel: "{time_remaining}"
        timeRemainingNatural: true
        criticalThreshold: 10
        lowThreshold: 30
        mediumThreshold: 70
        highThreshold: 90
        blinkCharging: false
        iconSize: 20
        criticalColor: "#D7474B"
        lowColor: "#FFCE08"
        chargingColor: "#39C559"
    }
}
