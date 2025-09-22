//
//  DecimalUtils.swift
//  bankey again
//
//  Created by lakshay sharma on 16/06/25.
//

import Foundation

extension Decimal{
    var doubleValue: Double {
        return NSDecimalNumber(decimal:self).doubleValue
    }
}
