import AppKit
import MenuGuardCore

final class MenuBarController {
    private let expandedLength = CGFloat(MenuBarLayout.expandedLength)
    private let toggleItem: NSStatusItem
    private let separatorItem: NSStatusItem

    private var state: MenuBarState
    private var autoCollapseTimer: Timer?
    private lazy var contextMenu: NSMenu = makeMenu()

    init() {
        Self.ensureDefaultVisiblePositions()
        toggleItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        separatorItem = NSStatusBar.system.statusItem(withLength: expandedLength)

        let collapseLength = MenuBarLayout.collapseLength(
            forScreenWidths: NSScreen.screens.map { Double($0.frame.width) }
        )
        state = MenuBarState(expandedLength: Double(expandedLength), collapseLength: collapseLength)

        configureStatusItems()
        if AppPreferences.keepExpandedOnLaunch {
            expand()
        } else {
            collapse()
        }

        NotificationCenter.default.addObserver(
            self,
            selector: #selector(screenParametersChanged),
            name: NSApplication.didChangeScreenParametersNotification,
            object: nil
        )
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(preferencesChanged),
            name: .menuGuardPreferencesChanged,
            object: nil
        )
    }

    deinit {
        NotificationCenter.default.removeObserver(self)
        autoCollapseTimer?.invalidate()
    }

    private func configureStatusItems() {
        toggleItem.autosaveName = "menuguard_toggle"
        separatorItem.autosaveName = "menuguard_separator"
        toggleItem.isVisible = true
        separatorItem.isVisible = true

        if let button = toggleItem.button {
            button.target = self
            button.action = #selector(togglePressed(_:))
            button.sendAction(on: [.leftMouseUp, .rightMouseUp])
            button.imagePosition = .imageOnly
            button.imageScaling = .scaleProportionallyDown
            button.toolTip = "MenuGuard: click to hide or show menu bar items"
        }

        if let button = separatorItem.button {
            button.imagePosition = .imageOnly
            button.imageScaling = .scaleProportionallyDown
            if let image = image(named: MenuBarAssets.separatorIconName) {
                button.image = image
            } else {
                button.attributedTitle = styledTitle(MenuBarSymbols.separator, size: 18, weight: .heavy)
            }
            button.toolTip = "MenuGuard separator: command-drag icons across this divider"
        }
        separatorItem.menu = contextMenu
    }

    @objc private func togglePressed(_ sender: NSStatusBarButton) {
        guard let event = NSApp.currentEvent else {
            toggle()
            return
        }

        if event.type == .rightMouseUp {
            showMenu(from: sender)
        } else {
            toggle()
        }
    }

    private func toggle() {
        state.isCollapsed ? expand() : collapse()
    }

    @objc private func expand() {
        state.expand()
        applyExpandedState()
        scheduleAutoCollapseIfNeeded()
    }

    @objc private func collapse() {
        autoCollapseTimer?.invalidate()
        autoCollapseTimer = nil
        state.collapse()
        applyCollapsedState()
    }

    @objc private func resetVisibleControls() {
        toggleItem.isVisible = true
        separatorItem.isVisible = true
        expand()
    }

    @objc private func quit() {
        NSApp.terminate(nil)
    }

    @objc private func openSettings() {
        SettingsWindowController.shared.show()
    }

    @objc private func screenParametersChanged() {
        let collapseLength = MenuBarLayout.collapseLength(
            forScreenWidths: NSScreen.screens.map { Double($0.frame.width) }
        )
        state.updateCollapseLength(collapseLength)
        applyCurrentState()
    }

    @objc private func preferencesChanged() {
        applyCurrentState()
    }

    private func applyExpandedState() {
        separatorItem.length = expandedLength
        applyToggleIcon(fallback: MenuBarSymbols.expandedToggle)
    }

    private func applyCollapsedState() {
        separatorItem.length = CGFloat(state.currentLength)
        applyToggleIcon(fallback: MenuBarSymbols.collapsedToggle)
    }

    private func makeMenu() -> NSMenu {
        let menu = NSMenu()

        let settingsItem = NSMenuItem(title: "设置...", action: #selector(openSettings), keyEquivalent: "")
        settingsItem.target = self
        menu.addItem(settingsItem)

        menu.addItem(NSMenuItem.separator())

        let quitItem = NSMenuItem(title: "退出 MenuGuard", action: #selector(quit), keyEquivalent: "")
        quitItem.target = self
        menu.addItem(quitItem)

        return menu
    }

    private func showMenu(from button: NSStatusBarButton) {
        contextMenu.popUp(positioning: nil, at: NSPoint(x: 0, y: button.bounds.maxY + 5), in: button)
    }

    private func applyToggleIcon(fallback: String) {
        guard let button = toggleItem.button else { return }

        if let image = image(named: MenuBarAssets.toggleIconName) {
            button.image = image
            button.attributedTitle = NSAttributedString(string: "")
        } else {
            button.image = nil
            button.attributedTitle = styledTitle(fallback, size: 17, weight: .heavy)
        }
    }

    private func image(named name: String) -> NSImage? {
        guard let url = Bundle.main.url(forResource: name, withExtension: MenuBarAssets.iconExtension),
              let image = NSImage(contentsOf: url)
        else {
            return nil
        }

        image.isTemplate = true
        image.size = NSSize(width: MenuBarLayout.iconSize, height: MenuBarLayout.iconSize)
        return image
    }

    private func styledTitle(_ title: String, size: CGFloat, weight: NSFont.Weight) -> NSAttributedString {
        NSAttributedString(
            string: title,
            attributes: [
                .font: NSFont.monospacedSystemFont(ofSize: size, weight: weight),
                .foregroundColor: NSColor.labelColor
            ]
        )
    }

    private static func ensureDefaultVisiblePositions() {
        let defaults = UserDefaults.standard
        let positions = MenuBarLayout.defaultVisiblePositions()
        let toggleKey = "NSStatusItem Preferred Position menuguard_toggle"
        let separatorKey = "NSStatusItem Preferred Position menuguard_separator"
        let bootstrapVersionKey = "MenuGuard Visible Position Bootstrap Version"
        let bootstrapVersion = 2

        if defaults.integer(forKey: bootstrapVersionKey) < bootstrapVersion {
            defaults.set(positions.toggle, forKey: toggleKey)
            defaults.set(positions.separator, forKey: separatorKey)
            defaults.set(bootstrapVersion, forKey: bootstrapVersionKey)
        } else {
            if defaults.object(forKey: toggleKey) == nil {
                defaults.set(positions.toggle, forKey: toggleKey)
            }
            if defaults.object(forKey: separatorKey) == nil {
                defaults.set(positions.separator, forKey: separatorKey)
            }
        }
        defaults.synchronize()
    }

    private func applyCurrentState() {
        if state.isCollapsed {
            applyCollapsedState()
        } else {
            applyExpandedState()
            scheduleAutoCollapseIfNeeded()
        }
    }

    private func scheduleAutoCollapseIfNeeded() {
        autoCollapseTimer?.invalidate()
        autoCollapseTimer = nil

        guard AppPreferences.autoCollapseEnabled, !state.isCollapsed else { return }

        autoCollapseTimer = Timer.scheduledTimer(withTimeInterval: AppPreferences.autoCollapseDelay, repeats: false) { [weak self] _ in
            self?.collapse()
        }
    }
}
