import XCTest

// Run this against the Apple TV simulator. The app receives real remote input.
final class FlightTests: XCTestCase {
    func testReplayEntry() {
        let app = XCUIApplication()
        let remote = XCUIRemote.shared
        app.launchEnvironment["UITEST_PRESET"] = "Transit"
        app.launch()
        let screen = app.buttons["flight"]
        XCTAssertTrue(screen.waitForExistence(timeout: 12))
        remote.press(.select)
        let preset = app.buttons["Flight preset"]
        XCTAssertTrue(preset.waitForExistence(timeout: 6))
        for _ in 0..<9 { remote.press(.down) }
        let replay = app.buttons["Replay jump"]
        XCTAssertTrue(replay.waitForExistence(timeout: 4))
        XCTAssertTrue(replay.hasFocus)
        remote.press(.select)
        XCTAssertTrue(screen.waitForExistence(timeout: 4))
        XCTAssertEqual(screen.label, "Flight controls")
        let entry = XCTAttachment(screenshot: XCUIScreen.main.screenshot())
        entry.name = "Restarted"
        entry.lifetime = .keepAlways
        add(entry)
        Thread.sleep(forTimeInterval: 6.0)
        let cruise = XCTAttachment(screenshot: XCUIScreen.main.screenshot())
        cruise.name = "Cruise"
        cruise.lifetime = .keepAlways
        add(cruise)
        app.terminate()
    }

    func testScene() {
        continueAfterFailure = false
        let app = XCUIApplication()
        let remote = XCUIRemote.shared
        app.launchEnvironment["UITEST_PRESET"] = "Transit"
        app.launchEnvironment["UITEST_TIMER"] = "fast"
        app.launch()
        let screen = app.buttons["flight"]
        XCTAssertTrue(screen.waitForExistence(timeout: 12))
        remote.press(.select)
        let preset = app.buttons["Flight preset"]
        XCTAssertTrue(preset.waitForExistence(timeout: 6))
        XCTAssertEqual(preset.value as? String, "Transit")
        remote.press(.right)
        XCTAssertEqual(preset.value as? String, "Coast")
        remote.press(.left)
        remote.press(.down)
        let mode = app.buttons["Exposure"]
        XCTAssertTrue(mode.hasFocus)
        remote.press(.right)
        XCTAssertEqual(mode.value as? String, "Shutter")
        let shot = XCTAttachment(screenshot: XCUIScreen.main.screenshot())
        shot.name = "Controls"
        shot.lifetime = .keepAlways
        add(shot)
        for (label, expected) in [("Color", "Nebula"), ("Speed", "1.25×"), ("Trail density", "105%"),
                                 ("Bloom", "110%"), ("Brightness", "95%"),
                                 ("Frame rate", "Cinematic 24 fps"), ("Sleep timer", "15 min")] {
            remote.press(.down)
            let row = app.buttons[label]
            XCTAssertTrue(row.hasFocus)
            if label == "Frame rate" {
                XCTAssertEqual(app.buttons[label].value as? String, "Smooth 60 fps")
            }
            remote.press(label == "Brightness" ? .left : .right)
            if label == "Frame rate" {
                XCTAssertEqual(app.buttons[label].value as? String, "Cinematic 24 fps")
                let cinematic = XCTAttachment(screenshot: XCUIScreen.main.screenshot())
                cinematic.name = "Cinematic"
                cinematic.lifetime = .keepAlways
                add(cinematic)
                remote.press(.left)
                XCTAssertEqual(app.buttons[label].value as? String, "Smooth 60 fps")
                remote.press(.right)
            }
            XCTAssertEqual(row.value as? String, expected)
        }
        XCTAssertTrue(screen.waitForExistence(timeout: 9))
        XCTAssertEqual(screen.label, "Resume flight")
        remote.press(.select)
        remote.press(.playPause)
        XCTAssertTrue(app.staticTexts.containing(NSPredicate(format: "label CONTAINS 'Paused'")).firstMatch.waitForExistence(timeout: 4))
        remote.press(.playPause)
        app.terminate()
        app.launchEnvironment = [:]
        app.launch()
        XCTAssertTrue(screen.waitForExistence(timeout: 10))
        remote.press(.select)
        XCTAssertTrue(preset.waitForExistence(timeout: 5))
        XCTAssertEqual(mode.value as? String, "Shutter")
        XCTAssertEqual(app.buttons["Speed"].value as? String, "1.25×")
        XCTAssertEqual(app.buttons["Sleep timer"].value as? String, "Off")
        XCTAssertEqual(app.buttons["Frame rate"].value as? String, "Cinematic 24 fps")
        remote.press(.right)
        XCTAssertEqual(app.buttons["Frame rate"].value as? String, "Cinematic 24 fps")
        remote.press(.menu)
        XCTAssertTrue(screen.waitForExistence(timeout: 5))
    }
}
