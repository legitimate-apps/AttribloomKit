import XCTest
import AttribloomKit

final class ClickHandoffTests: XCTestCase {
    private let token = "6638ecc3-c474-42d8-92f0-6f8503ccff47.signed_TEST-id"

    func testParsesBareTokenAndTrimsPastedWhitespace() {
        XCTAssertEqual(ClickHandoff.parse(token), token)
        XCTAssertEqual(ClickHandoff.parse(" \r\n\(token)\t "), token)
    }

    func testParsesBothHandoffOriginsAndIgnoresURLSuffixes() {
        XCTAssertEqual(ClickHandoff.parse("https://attribloom.com/c/\(token)"), token)
        XCTAssertEqual(
            ClickHandoff.parse(" \nhttps://api.attribloom.com/c/\(token)/?source=paste#ref\t"),
            token
        )
    }

    func testRejectsForeignAndMalformedHandoffs() {
        let malformed = [
            "",
            "no-signature",
            "\(token)/",
            "https://foreign.example/c/\(token)",
            "https://attribloom.com.foreign.example/c/\(token)",
            "https://attribloom.com@foreign.example/c/\(token)",
            "http://attribloom.com/c/\(token)",
            "https://www.attribloom.com/c/\(token)",
            "https://attribloom.com:8443/c/\(token)",
            "https://attribloom.com/r/\(token)",
            "https://attribloom.com/c/extra/\(token)",
            "https://attribloom.com/c/\(token)//",
            "https://attribloom.com/c/\(token)?value=one\nmore",
        ]
        for value in malformed {
            XCTAssertNil(ClickHandoff.parse(value), value)
        }
    }
}
