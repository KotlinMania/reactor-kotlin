#if canImport(Testing)
import Testing
import Reactor

@Suite("Reactor Swift Export Tests")
struct ReactorExportTests {
    @Test("Reactor swift module imported cleanly")
    func testSwiftModuleLoads() throws {
        #expect(Bool(true), "Reactor swift module imported cleanly")
    }
}
#elseif canImport(XCTest)
import XCTest
import Reactor

final class ReactorExportTests: XCTestCase {
    func testSwiftModuleLoads() throws {
        XCTAssertTrue(true, "Reactor swift module imported cleanly")
    }
}
#endif
