//
//  AppetizersApp.swift
//  Appetizers
//
//  Created by Ayush Kumar Singh on 11/01/26.
//

import SwiftUI

@main
struct AppetizersApp: App {
    
    var orderViewModel = OrderViewModel()
    
    var body: some Scene {
        WindowGroup {
            AppetizersTabView().environmentObject(orderViewModel)
        }
    }
}
