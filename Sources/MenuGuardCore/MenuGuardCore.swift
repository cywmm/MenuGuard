import Foundation

public enum MenuBarLayout {
    public static let expandedLength = 16.0
    public static let iconSize = 16.0

    public static func collapseLength(forScreenWidths widths: [Double]) -> Double {
        let widestWidth = widths.max() ?? 1728
        return max(500, min(widestWidth * 2, 10_000))
    }

    public static func defaultVisiblePositions() -> (toggle: Int, separator: Int) {
        // Lower positions sit closer to the right-side system menu extras. Keeping
        // the controls there prevents first launch from placing them off-screen.
        (toggle: 210, separator: 250)
    }
}

public enum MenuBarSymbols {
    public static let expandedToggle = ">"
    public static let collapsedToggle = "<"
    public static let separator = "|"
}

public enum MenuBarAssets {
    public static let toggleIconName = "menuguard-toggle"
    public static let separatorIconName = "menuguard-separator"
    public static let iconExtension = "png"
}

public enum MenuGuardVersion {
    public static func displayText(shortVersion: String?, buildNumber: String?) -> String {
        guard let shortVersion, !shortVersion.isEmpty else {
            return "版本未知"
        }

        return "版本 \(shortVersion)"
    }
}

public struct MenuBarState {
    public let expandedLength: Double
    public private(set) var collapseLength: Double
    public private(set) var currentLength: Double

    public var isCollapsed: Bool {
        currentLength > expandedLength
    }

    public init(expandedLength: Double, collapseLength: Double) {
        self.expandedLength = expandedLength
        self.collapseLength = collapseLength
        self.currentLength = expandedLength
    }

    public mutating func collapse() {
        currentLength = collapseLength
    }

    public mutating func expand() {
        currentLength = expandedLength
    }

    public mutating func updateCollapseLength(_ newLength: Double) {
        collapseLength = newLength
        if isCollapsed {
            currentLength = newLength
        }
    }
}
