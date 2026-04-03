//
//  OrderViewModel.swift
//  Appetizers
//
//  Created by Ayush Kumar Singh on 02/04/26.
//

import SwiftUI
import Combine

final class OrderViewModel: ObservableObject {
    
    @Published var orders: [Appetizer] = []
    
    var totalPrice: Double {
        orders.reduce(0, {$0 + $1.price})
    }
    
    func addToOrder(appetizer: Appetizer) {
        orders.append(appetizer)
    }
    
    func delete(at offsets: IndexSet){
        orders.remove(atOffsets: offsets)
    }
}
