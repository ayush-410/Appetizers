//
//  ContentView.swift
//  Appetizers
//
//  Created by Ayush Kumar Singh on 11/01/26.
//

import SwiftUI

struct AppetizersTabView: View {
    
    @EnvironmentObject var viewModel: OrderViewModel
    
    var body: some View {
        TabView{
            AppetizerListView()
                .tabItem { Label("Home", systemImage: "house") }
            AccountView()
                .tabItem { Label("Account", systemImage: "person") }
            OrderView()
                .tabItem { Label("Order", systemImage: "bag") }
                .badge(viewModel.orders.count)
        }
    }
}

#Preview {
    AppetizersTabView()
}
