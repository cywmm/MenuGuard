import XCTest
@testable import MenuGuardCore

final class MenuGuardVersionTests: XCTestCase {
    func testDisplayTextUsesShortVersion() {
        XCTAssertEqual(
            MenuGuardVersion.displayText(shortVersion: "0.1.0", buildNumber: "1"),
            "版本 0.1.0"
        )
    }

    func testDisplayTextFallsBackWhenVersionIsMissing() {
        XCTAssertEqual(
            MenuGuardVersion.displayText(shortVersion: nil, buildNumber: nil),
            "版本未知"
        )
    }
}
