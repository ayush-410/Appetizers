//
//  Appetizer.swift
//  Appetizers
//
//  Created by Ayush Kumar Singh on 27/03/26.
//

import Foundation

struct Appetizer: Decodable, Identifiable {
    let id: String
    let name: String
    let description: String
    let price: Double
    let imageURL: String
    let calories: Int
    let protein: Int
    let carbs: Int
}


struct MockData {
    
    static let mockAppetizer = Appetizer(id: "001", name: "Test Appetizer UI", description: "Appetizer looks very delicious and tasty", price: 99.9, imageURL: "", calories: 100, protein: 50, carbs: 700)
    
    static let appetizerList = [mockAppetizer,mockAppetizer,mockAppetizer,mockAppetizer,mockAppetizer]
}

