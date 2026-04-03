//
//  Date+Ext.swift
//  Appetizers
//
//  Created by Ayush Kumar Singh on 02/04/26.
//

import Foundation

extension Date {
    
    var eighteenYearsAgo: Date {
        return Calendar.current.date(byAdding: .year, value: -18, to: self)!
    }
    
    var hundredYearsAgo: Date {
        return Calendar.current.date(byAdding: .year, value: -100, to: self)!
    }
    
}
