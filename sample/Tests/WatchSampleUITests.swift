import XCTest

// Simulator only. Running the scheme's tests never sends a command to a physical watch.
#if targetEnvironment(simulator)
final class WatchSampleUITests: XCTestCase {
    let app = XCUIApplication()

    override func setUp() {
        super.setUp()
        continueAfterFailure = false
    }

    private func capture(_ name: String) {
        let shot = XCTAttachment(screenshot: app.screenshot())
        shot.name = name
        shot.lifetime = .keepAlways
        add(shot)
    }

    private func tap(_ button: XCUIElement) {
        if !button.exists { XCTAssertTrue(button.waitForExistence(timeout: 6)) }
        button.tap()
    }

    private func workflow(zh: Bool) {
        let language = zh ? "zh-Hans" : "en"
        app.launchArguments = ["-AppleLanguages", "(\(language))", "-AppleLocale", zh ? "zh_CN" : "en_US"]
        app.launch()
        let buttons = app.buttons
        tap(buttons["scan"])
        let rows = buttons.matching(identifier: "watchRow")
        let strongest = rows.matching(NSPredicate(format: "label CONTAINS '-43 dBm'")).firstMatch
        XCTAssertTrue(strongest.waitForExistence(timeout: 5))
        tap(buttons["stop"])
        XCTAssertTrue(buttons["scan"].waitForExistence(timeout: 4))
        capture(language + "-device")
        let results = rows.allElementsBoundByIndex
        XCTAssertEqual(results.count, 3)
        let addresses = ["02:00:00:00:02:A2", "02:00:00:00:01:B7", "02:00:00:00:03:F1"]
        for (index, row) in results.enumerated() {
            XCTAssertTrue(row.label.contains(addresses[index]), row.label)
            XCTAssertTrue(row.label.contains(["-43 dBm", "-65 dBm", "-78 dBm"][index]), row.label)
        }
        tap(results[0])
        tap(buttons[zh ? "允许配对" : "Pair"].firstMatch)
        XCTAssertTrue(app.staticTexts["86%"].waitForExistence(timeout: 6))
        tap(app.tabBars.buttons.element(boundBy: 1))
        let search = app.textFields["searchField"]
        XCTAssertTrue(search.waitForExistence(timeout: 4))
        capture(language + "-features")
        tap(search)
        search.typeText("getGoal\n")
        tap(buttons["feature.getGoal"])
        tap(buttons["run"])
        let result = app.staticTexts["result"]
        XCTAssertTrue(result.waitForExistence(timeout: 5))
        XCTAssertTrue(result.label.contains("8000"))
        if !zh {
            let input = app.textFields["goalInput"]
            tap(input)
            input.typeText("9100")
            app.staticTexts["result"].tap()
            tap(buttons["writeGoal"])
            tap(buttons["Confirm"].firstMatch)
            let check = XCTNSPredicateExpectation(predicate: NSPredicate(format: "label CONTAINS '9100'"), object: result)
            XCTAssertEqual(XCTWaiter.wait(for: [check], timeout: 6), .completed)
        }
        tap(buttons["showLogs"])
        XCTAssertTrue(app.staticTexts["getGoal · .none"].waitForExistence(timeout: 4))
        capture(language + "-logs")
        XCTAssertFalse(app.staticTexts.matching(NSPredicate(format: "label CONTAINS '9100' OR label CONTAINS 'Da Fit S3' OR label CONTAINS '02:00:00:00:'")).firstMatch.exists)
        tap(buttons["clear"])
        tap(buttons[zh ? "全部清空" : "Clear all"].firstMatch)
        XCTAssertFalse(buttons["copy"].isEnabled)
        tap(app.tabBars.buttons.element(boundBy: 0))
        tap(buttons["disconnect"])
        tap(buttons["reconnect"])
        tap(buttons[zh ? "允许配对" : "Pair"].firstMatch)
        XCTAssertTrue(app.staticTexts["86%"].waitForExistence(timeout: 5))
        tap(buttons["unpair"])
        tap(buttons[zh ? "确认解绑" : "Unpair"].firstMatch)
        XCTAssertTrue(buttons["scan"].waitForExistence(timeout: 4))
        XCTAssertFalse(buttons["reconnect"].exists)
    }

    private func connectAndShowFeatures() {
        app.launchArguments = ["-AppleLanguages", "(en)", "-AppleLocale", "en_US"]
        app.launch()
        let buttons = app.buttons
        tap(buttons["scan"])
        let watch = buttons.matching(identifier: "watchRow").matching(NSPredicate(format: "label CONTAINS '-43 dBm'")).firstMatch
        tap(watch)
        tap(buttons["Pair"].firstMatch)
        XCTAssertTrue(app.staticTexts["86%"].waitForExistence(timeout: 6))
        tap(app.tabBars.buttons.element(boundBy: 1))
    }

    private func open(_ id: String, first: Bool = false) {
        let buttons = app.buttons
        if !first { tap(app.navigationBars.buttons.element(boundBy: 0)) }
        let search = app.textFields["searchField"]
        if !first { tap(buttons["clearSearch"]) }
        tap(search)
        search.typeText(id + "\n")
        tap(buttons["feature." + id])
    }

    func testModuleActions() {
        connectAndShowFeatures()
        let buttons = app.buttons
        open("setQuickView", first: true)
        let toggle = app.switches["field.isOn"]
        XCTAssertTrue(toggle.waitForExistence(timeout: 4))
        toggle.coordinate(withNormalizedOffset: CGVector(dx: 0.93, dy: 0.5)).tap()
        tap(buttons["run"])
        tap(buttons["Confirm"].firstMatch)
        tap(buttons["readback"])
        tap(buttons["run"])
        let result = app.staticTexts["result"]
        XCTAssertTrue(result.waitForExistence(timeout: 4))
        XCTAssertTrue(result.label.contains("isOn = 1"), result.label)
        open("getLanguage")
        tap(buttons["run"])
        XCTAssertTrue(result.waitForExistence(timeout: 4))
        XCTAssertTrue(result.label.contains("supportLanguagesHander"), result.label)
        open("setStartSingleHR")
        tap(buttons["run"])
        tap(buttons["Confirm"].firstMatch)
        let heart = app.staticTexts["result.receiveHeartRate"]
        XCTAssertTrue(heart.waitForExistence(timeout: 4))
        XCTAssertTrue(heart.label.contains("72"))
        capture("en-measurement")
        tap(buttons["stopAction"])
        XCTAssertTrue(app.staticTexts["result.setStopSingleHR"].waitForExistence(timeout: 5))
        tap(buttons["showLogs"])
        XCTAssertTrue(app.staticTexts["receiveHeartRate"].waitForExistence(timeout: 4))
    }

    func testWatchFacesAndFirmware() {
        connectAndShowFeatures()
        let buttons = app.buttons
        let result = app.staticTexts["result"]
        open("startUpgrede", first: true)
        tap(buttons["run"])
        tap(buttons["Confirm"].firstMatch)
        XCTAssertTrue(result.waitForExistence(timeout: 5))
        XCTAssertTrue(result.label.contains("checkLatest"), result.label)

        for method in ["getSoftver", "getNewWatchFaceSupportModel", "getDevicePlatformInfo"] {
            open(method)
            tap(buttons["run"])
            XCTAssertTrue(result.waitForExistence(timeout: 5))
        }
        open("getNewWatchFaceTagList")
        let templates = app.textFields["field.supportModel"]
        XCTAssertTrue(templates.waitForExistence(timeout: 5))
        XCTAssertEqual(templates.value as? String, "12,14,18")
        XCTAssertEqual(app.textFields["field.ver"].value as? String, "DEMO-1.2")
        if !buttons["run"].isHittable { app.swipeUp() }
        tap(buttons["run"])
        XCTAssertTrue(result.waitForExistence(timeout: 5))
        XCTAssertTrue(result.label.contains("Classic"), result.label)

        for method in ["getMac", "checkLatest"] {
            open(method)
            tap(buttons["run"])
            XCTAssertTrue(result.waitForExistence(timeout: 5))
        }
        XCTAssertTrue(result.label.contains("DEMO-1.3"), result.label)
        open("startUpgrede")
        tap(buttons["run"])
        tap(buttons["Confirm"].firstMatch)
        let upgrade = app.staticTexts["result.receiveUpgrede"]
        XCTAssertTrue(upgrade.waitForExistence(timeout: 5))
        let completed = XCTNSPredicateExpectation(predicate: NSPredicate(format: "label CONTAINS 'completed' AND label CONTAINS '100'"), object: upgrade)
        XCTAssertEqual(XCTWaiter.wait(for: [completed], timeout: 7), .completed)
        capture("en-upgrade")

        tap(buttons["choose.startUpgradeFromFile"])
        tap(buttons["file.path"])
        tap(buttons["Cancel"].firstMatch)
        tap(buttons["run"])
        tap(buttons["Confirm"].firstMatch)
        XCTAssertTrue(result.waitForExistence(timeout: 4))
        XCTAssertTrue(result.label.contains("path"), result.label)
    }

    func testChinese() { workflow(zh: true) }
    func testEnglish() { workflow(zh: false) }
}
#endif
