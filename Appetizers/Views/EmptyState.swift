//
//  EmptyState.swift
//  Appetizers
//
//  Created by Ayush Kumar Singh on 02/04/26.
//

import SwiftUI

struct EmptyState: View {
    
    let image: String
    let message: String
    
    var body: some View {
        ZStack {
            
            Color(.systemBackground)
                .ignoresSafeArea(edges: .bottom)
            
            VStack {
                Image(image)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(height: 150)
                
                Text(message)
                    .font(.title3)
                    .fontWeight(.semibold)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding()
            }
            .offset(y: -50)
        }
        
    }
}

#Preview {
    EmptyState(image: "empty-order", message: "This is test message.\n I want to multiline UI. So that it looks great.")
}
