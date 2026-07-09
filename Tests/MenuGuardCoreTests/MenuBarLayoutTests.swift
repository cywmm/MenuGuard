import XCTest
@testable import MenuGuardCore

final class MenuBarLayoutTests: XCTestCase {
    func testCollapseLengthUsesWidestScreenAndBoundsResult() {
        XCTAssertEqual(MenuBarLayout.collapseLength(forScreenWidths: [1440, 3024, 2560]), 6048)
        XCTAssertEqual(MenuBarLayout.collapseLength(forScreenWidths: [200]), 500)
        XCTAssertEqual(MenuBarLayout.collapseLength(forScreenWidths: [8000]), 10_000)
    }

    func testExpandedAndCollapsedLengthsProduceStableState() {
        var state = MenuBarState(expandedLength: 22, collapseLength: 3000)

        XCTAssertFalse(state.isCollapsed)

        state.collapse()
        XCTAssertTrue(state.isCollapsed)
        XCTAssertEqual(state.currentLength, 3000)

        state.expand()
        XCTAssertFalse(state.isCollapsed)
        XCTAssertEqual(state.currentLength, 22)
    }

    func testUpdatingCollapseLengthKeepsCollapsedStateCollapsed() {
        var state = MenuBarState(expandedLength: 22, collapseLength: 3000)
        state.collapse()

        state.updateCollapseLength(5000)

        XCTAssertTrue(state.isCollapsed)
        XCTAssertEqual(state.currentLength, 5000)
    }

    func testDefaultVisiblePositionsKeepControlsNearRightSide() {
        let positions = MenuBarLayout.defaultVisiblePositions()

        XCTAssertEqual(positions.toggle, 210)
        XCTAssertEqual(positions.separator, 250)
        XCTAssertLessThan(positions.toggle, positions.separator)
    }

    func testSymbolsStaySimpleAndReadable() {
        XCTAssertEqual(MenuBarSymbols.expandedToggle, ">")
        XCTAssertEqual(MenuBarSymbols.collapsedToggle, "<")
        XCTAssertEqual(MenuBarSymbols.separator, "|")
    }

    func testExpandedLengthMatchesHiddenBarSpacing() {
        XCTAssertEqual(MenuBarLayout.expandedLength, 16)
        XCTAssertEqual(MenuBarLayout.iconSize, 16)
    }

    func testCustomAssetNamesAreStable() {
        XCTAssertEqual(MenuBarAssets.toggleIconName, "menuguard-toggle")
        XCTAssertEqual(MenuBarAssets.separatorIconName, "menuguard-separator")
        XCTAssertEqual(MenuBarAssets.iconExtension, "png")
    }
}
