import Yasb.Widgets

// YASB's QuickLaunch with its settings; change any value here
QuickLaunch {
    settings {
        hotkey: "alt+space"
        placeholder: "Search..."
        rememberLastQuery: false
        maxResults: 50
        showIcons: true
        homePage: false
        compactMode: false
        compactText: false
        resultIconSize: 32
        popupWidth: 720
        popupHeight: 480
        // v2 hid the bar icon (font-size: 1px); the launcher is hotkey-only
        icon: ""
        apps {
            enabled: true
            prefix: "*"
            priority: 0
            options: ({ show_recent: true, max_recent: 5, show_description: true })
        }
        calculator {
            enabled: true
            prefix: "*"
            priority: 2
        }
        clipboardHistory {
            enabled: true
            prefix: "v"
            priority: 3
            options: ({ max_items: 30, show_preview: true })
        }
        color {
            enabled: true
            prefix: "c"
            priority: 4
        }
        currency {
            enabled: true
            prefix: "$"
            priority: 5
        }
        emoji {
            enabled: true
            prefix: ":"
            priority: 7
        }
        fileSearch {
            enabled: true
            prefix: "/"
            priority: 8
            options: ({ backend: "disk", show_path: true, show_preview: true })
        }
        githubNotifications {
            enabled: false
            prefix: "gh"
            priority: 0
        }
        killProcess {
            enabled: true
            prefix: "kill"
            priority: 12
        }
        windowsSettings {
            enabled: true
            prefix: "s"
            priority: 14
        }
        snippets {
            enabled: true
            prefix: ";"
            priority: 15
            options: ({ type_delay: 200 })
        }
        ssh {
            enabled: true
            prefix: "ssh"
            priority: 0
        }
        systemCommands {
            enabled: true
            prefix: "*"
            priority: 16
        }
        unitConverter {
            enabled: true
            prefix: "u"
            priority: 17
        }
        webSearch {
            enabled: true
            prefix: "*"
            priority: 99
            options: ({ engine: "google", custom_engines: [], remove_engines: ["brave", "bing", "duckduckgo", "stackoverflow", "x", "wikipedia", "github", "youtube", "reddit"] })
        }
        windowSwitcher {
            enabled: true
            prefix: "w"
            priority: 0
        }
        windowsTerminal {
            enabled: true
            prefix: "wt"
            priority: 21
        }
    }
}
