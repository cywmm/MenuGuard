import AppKit
import MenuGuardCore

final class SettingsWindowController: NSWindowController {
    static let shared = SettingsWindowController()

    private let launchAtLoginCheckbox = NSButton(checkboxWithTitle: "开机自动启动", target: nil, action: nil)
    private let keepExpandedCheckbox = NSButton(checkboxWithTitle: "启动时保持展开", target: nil, action: nil)
    private let autoCollapseCheckbox = NSButton(checkboxWithTitle: "展开后定时折叠", target: nil, action: nil)
    private let autoCollapseDelaySlider = NSSlider(value: AppPreferences.autoCollapseDelay, minValue: 3, maxValue: 120, target: nil, action: nil)
    private let autoCollapseDelayValue = NSTextField(labelWithString: "")
    private let versionLabel = NSTextField(labelWithString: "")

    private init() {
        let window = NSWindow(
            contentRect: NSRect(x: 0, y: 0, width: 380, height: 250),
            styleMask: [.titled, .closable],
            backing: .buffered,
            defer: false
        )
        window.title = "MenuGuard 设置"
        window.center()
        super.init(window: window)
        buildContent()
        refresh()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func show() {
        refresh()
        window?.center()
        window?.makeKeyAndOrderFront(nil)
        NSApp.activate(ignoringOtherApps: true)
    }

    private func buildContent() {
        guard let contentView = window?.contentView else { return }

        let stack = NSStackView()
        stack.orientation = .vertical
        stack.alignment = .leading
        stack.spacing = 14
        stack.edgeInsets = NSEdgeInsets(top: 18, left: 20, bottom: 18, right: 20)
        stack.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            stack.topAnchor.constraint(equalTo: contentView.topAnchor),
            stack.bottomAnchor.constraint(lessThanOrEqualTo: contentView.bottomAnchor)
        ])

        stack.addArrangedSubview(launchAtLoginCheckbox)
        stack.addArrangedSubview(keepExpandedCheckbox)
        stack.addArrangedSubview(autoCollapseCheckbox)
        stack.addArrangedSubview(row(title: "折叠延迟", slider: autoCollapseDelaySlider, valueLabel: autoCollapseDelayValue))
        stack.addArrangedSubview(versionLabel)

        versionLabel.textColor = .secondaryLabelColor
        versionLabel.font = .systemFont(ofSize: NSFont.smallSystemFontSize)

        launchAtLoginCheckbox.target = self
        launchAtLoginCheckbox.action = #selector(launchAtLoginChanged(_:))
        keepExpandedCheckbox.target = self
        keepExpandedCheckbox.action = #selector(keepExpandedChanged(_:))
        autoCollapseCheckbox.target = self
        autoCollapseCheckbox.action = #selector(autoCollapseChanged(_:))
        autoCollapseDelaySlider.target = self
        autoCollapseDelaySlider.action = #selector(autoCollapseDelayChanged(_:))
    }

    private func row(title: String, slider: NSSlider, valueLabel: NSTextField) -> NSView {
        let titleLabel = NSTextField(labelWithString: title)
        titleLabel.widthAnchor.constraint(equalToConstant: 86).isActive = true
        valueLabel.alignment = .right
        valueLabel.widthAnchor.constraint(equalToConstant: 42).isActive = true
        slider.widthAnchor.constraint(equalToConstant: 175).isActive = true

        let row = NSStackView(views: [titleLabel, slider, valueLabel])
        row.orientation = .horizontal
        row.alignment = .centerY
        row.spacing = 10
        return row
    }

    private func refresh() {
        launchAtLoginCheckbox.state = AppPreferences.launchAtLogin ? .on : .off
        keepExpandedCheckbox.state = AppPreferences.keepExpandedOnLaunch ? .on : .off
        autoCollapseCheckbox.state = AppPreferences.autoCollapseEnabled ? .on : .off
        autoCollapseDelaySlider.doubleValue = AppPreferences.autoCollapseDelay
        autoCollapseDelaySlider.isEnabled = AppPreferences.autoCollapseEnabled
        versionLabel.stringValue = Self.versionText()
        updateValueLabels()
    }

    private func updateValueLabels() {
        autoCollapseDelayValue.stringValue = "\(Int(AppPreferences.autoCollapseDelay)) 秒"
        autoCollapseDelayValue.isEnabled = AppPreferences.autoCollapseEnabled
    }

    @objc private func launchAtLoginChanged(_ sender: NSButton) {
        AppPreferences.launchAtLogin = sender.state == .on
        LoginItemController.setEnabled(AppPreferences.launchAtLogin)
        refresh()
    }

    @objc private func keepExpandedChanged(_ sender: NSButton) {
        AppPreferences.keepExpandedOnLaunch = sender.state == .on
        refresh()
    }

    @objc private func autoCollapseChanged(_ sender: NSButton) {
        AppPreferences.autoCollapseEnabled = sender.state == .on
        refresh()
    }

    @objc private func autoCollapseDelayChanged(_ sender: NSSlider) {
        AppPreferences.autoCollapseDelay = sender.doubleValue.rounded()
        refresh()
    }

    private static func versionText() -> String {
        MenuGuardVersion.displayText(
            shortVersion: Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String,
            buildNumber: Bundle.main.infoDictionary?["CFBundleVersion"] as? String
        )
    }
}
