//
//  OrderView.swift
//  Appetizers
//
//  Created by Ayush Kumar Singh on 10/02/26.
//

import SwiftUI

struct OrderView: View {
    
    @EnvironmentObject var viewModel: OrderViewModel
    
    var body: some View {
        NavigationStack {
            ZStack {
                VStack {
                    List{
                        ForEach(viewModel.orders) { appetizer in
                            AppetizerListCell(appetizer: appetizer)
                        }
                        .onDelete { indexSet in
                            viewModel.delete(at: indexSet)
                        }
                    }
                    .listStyle(.plain)
                    
                    Button {
                        print("Checkout")
                    } label: {
                        APButtonLabel(title: "$\(viewModel.totalPrice, specifier: "%0.2f") - Place Order")
                    }
                    .padding(.bottom,25)
                }
                
                if viewModel.orders.isEmpty {
                    EmptyState(image: "empty-order", message: "You have no items in your order. Please order an Appetizer.")
                }
            }
            .navigationTitle("📋 Order")
        }
    }
}

#Preview {
    OrderView()
        .environmentObject(OrderViewModel())
}
