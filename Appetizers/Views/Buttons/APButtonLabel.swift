//
//  APButtonLabel.swift
//  Appetizers
//
//  Created by Ayush Kumar Singh on 31/03/26.
//

import SwiftUI

struct APButtonLabel: View {
    
    let title: LocalizedStringKey
    
    var body: some View {
        Text(title)
            .font(.title3)
            .fontWeight(.semibold)
            .frame(width: 260, height: 50)
            .foregroundColor(.white)
            .background(Color.brandPrimary)
            .cornerRadius(10)
    }
}

#Preview {
    APButtonLabel(title: "Test Title")
}
