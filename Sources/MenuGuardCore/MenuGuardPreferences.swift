import Foundation

public struct MenuGuardPreferenceValues: Equatable {
    public static let defaults = MenuGuardPreferenceValues(
        keepExpandedOnLaunch: true,
        launchAtLogin: false,
        autoCollapseEnabled: true,
        autoCollapseDelay: 10
    )

    public let keepExpandedOnLaunch: Bool
    public let launchAtLogin: Bool
    public let autoCollapseEnabled: Bool
    public let autoCollapseDelay: Double

    public init(
        keepExpandedOnLaunch: Bool = true,
        launchAtLogin: Bool = false,
        autoCollapseEnabled: Bool = true,
        autoCollapseDelay: Double = 10
    ) {
        self.keepExpandedOnLaunch = keepExpandedOnLaunch
        self.launchAtLogin = launchAtLogin
        self.autoCollapseEnabled = autoCollapseEnabled
        self.autoCollapseDelay = min(max(autoCollapseDelay, 3), 120)
    }
}
