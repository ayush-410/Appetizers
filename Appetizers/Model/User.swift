//
//  User.swift
//  Appetizers
//
//  Created by Ayush Kumar Singh on 01/04/26.
//

import Foundation

struct User: Codable {
    var firstName: String = ""
    var lastName: String = ""
    var email: String = ""
    var birthDate: Date = Date()
    var extraNapkins: Bool = false
    var frequentRefills: Bool = false
}
