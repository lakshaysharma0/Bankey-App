//
//  CurrencyFormatterTests.swift
//  bankeyagainUnitTests
//
//  Created by lakshay sharma on 24/07/25.
//

import Foundation

import XCTest

@testable import bankey_again

class Test: XCTestCase {
    var formatter: CurrencyFormatter!
    
    override func setUp() {
        super.setUp()
        formatter = CurrencyFormatter()
    }
    
    func testBreakDollarIntoCents() throws{
        let result = formatter.breakIntoDollarsAndCents(929466.23)
        XCTAssertEqual(result.0, " 9,29,466")// this space is a non-breaking space option+spacebar, normal spacebar will give error because Your Code's Output: CurrencyFormatter (which likely uses Apple's NumberFormatter internally) produces a non-breaking space ( ). This is a special character used in typography to ensure that a currency symbol and its number don't get separated by a line break.
        XCTAssertEqual(result.1, "23")
    }
    
    func testDollarFormatted() throws {
        let result = formatter.dollarsFormatted(929466.23)
        XCTAssertEqual(result, "₹ 9,29,466.23")// this space is a non-breaking space option+spacebar
    }
    
    func testZeroDollarFormatted() throws{
        let result = formatter.dollarsFormatted(0.00)
        XCTAssertEqual(result, "₹ 0.00")// this space is a non-breaking space option+spacebar

    }
}
