import XCTest
@testable import MenuGuardCore

final class MenuGuardPreferencesTests: XCTestCase {
    func testDefaultPreferencesFavorVisibleRecoverableBehavior() {
        let defaults = MenuGuardPreferenceValues.defaults

        XCTAssertTrue(defaults.keepExpandedOnLaunch)
        XCTAssertFalse(defaults.launchAtLogin)
        XCTAssertTrue(defaults.autoCollapseEnabled)
        XCTAssertEqual(defaults.autoCollapseDelay, 10)
    }

    func testPreferenceValuesClampAutoCollapseDelay() {
        XCTAssertEqual(MenuGuardPreferenceValues(autoCollapseDelay: 1).autoCollapseDelay, 3)
        XCTAssertEqual(MenuGuardPreferenceValues(autoCollapseDelay: 300).autoCollapseDelay, 120)
    }

}
