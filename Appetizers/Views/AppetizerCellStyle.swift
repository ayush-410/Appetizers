//
//  AppetizerCellStyle.swift
//  Appetizers
//
//  Created by Ayush Kumar Singh on 03/04/26.
//

import SwiftUI

struct AppetizerCellStyle: ViewModifier {
    
    func body(content: Content) -> some View {
        content
            .frame(width: 120, height: 90)
            .cornerRadius(8)
    }
    
}

extension View {
    
    func appetizerCellStyle() -> some View {
        return self.modifier(AppetizerCellStyle())
    }
    
}
