import Foundation
import MenuGuardCore

extension Notification.Name {
    static let menuGuardPreferencesChanged = Notification.Name("menuGuardPreferencesChanged")
}

enum AppPreferences {
    private enum Key {
        static let keepExpandedOnLaunch = "keepExpandedOnLaunch"
        static let launchAtLogin = "launchAtLogin"
        static let autoCollapseEnabled = "autoCollapseEnabled"
        static let autoCollapseDelay = "autoCollapseDelay"
    }

    static func registerDefaults() {
        let defaults = MenuGuardPreferenceValues.defaults
        UserDefaults.standard.removeObject(forKey: "iconSize")
        UserDefaults.standard.removeObject(forKey: "separatorWidth")
        UserDefaults.standard.removeObject(forKey: "displayMode")
        UserDefaults.standard.register(defaults: [
            Key.keepExpandedOnLaunch: defaults.keepExpandedOnLaunch,
            Key.launchAtLogin: defaults.launchAtLogin,
            Key.autoCollapseEnabled: defaults.autoCollapseEnabled,
            Key.autoCollapseDelay: defaults.autoCollapseDelay
        ])
    }

    static var values: MenuGuardPreferenceValues {
        return MenuGuardPreferenceValues(
            keepExpandedOnLaunch: UserDefaults.standard.bool(forKey: Key.keepExpandedOnLaunch),
            launchAtLogin: UserDefaults.standard.bool(forKey: Key.launchAtLogin),
            autoCollapseEnabled: UserDefaults.standard.bool(forKey: Key.autoCollapseEnabled),
            autoCollapseDelay: UserDefaults.standard.double(forKey: Key.autoCollapseDelay)
        )
    }

    static var keepExpandedOnLaunch: Bool {
        get { values.keepExpandedOnLaunch }
        set { set(MenuGuardPreferenceValues(keepExpandedOnLaunch: newValue, launchAtLogin: launchAtLogin, autoCollapseEnabled: autoCollapseEnabled, autoCollapseDelay: autoCollapseDelay)) }
    }

    static var launchAtLogin: Bool {
        get { values.launchAtLogin }
        set { set(MenuGuardPreferenceValues(keepExpandedOnLaunch: keepExpandedOnLaunch, launchAtLogin: newValue, autoCollapseEnabled: autoCollapseEnabled, autoCollapseDelay: autoCollapseDelay)) }
    }

    static var autoCollapseEnabled: Bool {
        get { values.autoCollapseEnabled }
        set { set(MenuGuardPreferenceValues(keepExpandedOnLaunch: keepExpandedOnLaunch, launchAtLogin: launchAtLogin, autoCollapseEnabled: newValue, autoCollapseDelay: autoCollapseDelay)) }
    }

    static var autoCollapseDelay: Double {
        get { values.autoCollapseDelay }
        set { set(MenuGuardPreferenceValues(keepExpandedOnLaunch: keepExpandedOnLaunch, launchAtLogin: launchAtLogin, autoCollapseEnabled: autoCollapseEnabled, autoCollapseDelay: newValue)) }
    }

    private static func set(_ values: MenuGuardPreferenceValues) {
        UserDefaults.standard.set(values.keepExpandedOnLaunch, forKey: Key.keepExpandedOnLaunch)
        UserDefaults.standard.set(values.launchAtLogin, forKey: Key.launchAtLogin)
        UserDefaults.standard.set(values.autoCollapseEnabled, forKey: Key.autoCollapseEnabled)
        UserDefaults.standard.set(values.autoCollapseDelay, forKey: Key.autoCollapseDelay)
        NotificationCenter.default.post(name: .menuGuardPreferencesChanged, object: nil)
    }
}
