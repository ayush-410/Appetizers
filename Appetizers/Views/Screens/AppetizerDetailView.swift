//
//  AppetizerDetailView.swift
//  Appetizers
//
//  Created by Ayush Kumar Singh on 30/03/26.
//

import SwiftUI

struct AppetizerDetailView: View {
    
    let appetizer: Appetizer
    @Binding var isShowingDetail: Bool
    @EnvironmentObject var orderViewModel: OrderViewModel
    
    var body: some View {
        VStack {
//            AppetizerRemoteImage(urlString: appetizer.imageURL)
//                .aspectRatio(contentMode: .fill)
//                .frame(width: 300, height: 225)
            AsyncImage(url: URL(string: appetizer.imageURL)) { image in
                image
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 300, height: 225)
            } placeholder: {
                Image("food-placeholder")
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 300, height: 225)
            }

            VStack {
                Text(appetizer.name)
                    .font(.title2)
                    .fontWeight(.semibold)
                
                Text(appetizer.description)
                    .multilineTextAlignment(.center)
                    .font(.body)
                    .padding()
                
                HStack(spacing: 40) {
                    NutritionInfo(title: "Calories", value: "\(appetizer.calories)")
                    NutritionInfo(title: "Carbs", value: "\(appetizer.carbs) g")
                    NutritionInfo(title: "Proteins", value: "\(appetizer.protein) g")
                }
            }
            
            Spacer()
            
            Button {
                orderViewModel.addToOrder(appetizer: appetizer)
                isShowingDetail.toggle()
            } label: {
                APButtonLabel(title: "$\(appetizer.price, specifier: "%.2f") - Add to Order")
            }
            .padding(.bottom,30)
        }
        .frame(width: 300, height: 525)
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(radius: 40)
        .overlay(alignment: .topTrailing) {
            Button {
                isShowingDetail.toggle()
            } label: {
                XDismissButtonLabel()
            }
        }
    }
}

#Preview {
    AppetizerDetailView(appetizer: MockData.mockAppetizer, isShowingDetail: .constant(false))
}

struct NutritionInfo: View {
    
    let title: String
    let value: String
    
    var body: some View {
        VStack {
            Text(title)
                .bold()
                .font(.caption)
            
            Text(value)
                .italic()
                .foregroundColor(.secondary)
                .fontWeight(.semibold)
        }
    }
}
