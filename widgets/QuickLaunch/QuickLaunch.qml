import Yasb.Widgets

// YASB's QuickLaunch with its settings; change any value here
QuickLaunch {
  settings {
    hotkey: "alt+space"
    placeholder: "Search..."
    resultIconSize: 32
    // No icon on the bar; the launcher opens with the hotkey
    icon: ""
    // `options` replaces the provider's whole options object, so each one lists every option
    apps {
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
    }
    color {
      prefix: "c"
      priority: 4
    }
    currency {
      enabled: true
      priority: 5
    }
    emoji {
      enabled: true
      priority: 7
    }
    fileSearch {
      priority: 8
      options: ({ backend: "disk", show_path: true, show_preview: true })
    }
    githubNotifications {
      enabled: false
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
      priority: 15
    }
    ssh {
      enabled: true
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
    }
    windowsTerminal {
      enabled: true
      priority: 21
    }
  }
}
