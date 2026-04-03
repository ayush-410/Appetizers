//
//  LoadingView.swift
//  Appetizers
//
//  Created by Ayush Kumar Singh on 02/04/26.
//

import SwiftUI

struct LoadingView: View {
    var body: some View {
        ZStack {
            
            Color(.systemBackground)
                .ignoresSafeArea(edges: .all)
            
            ProgressView()
                .progressViewStyle(.circular)
                .tint(.brandPrimary)
                .scaleEffect(2)
        }
    }
}

#Preview {
    LoadingView()
}
