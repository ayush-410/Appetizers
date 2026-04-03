//
//  XDismissButtonLabel.swift
//  Appetizers
//
//  Created by Ayush Kumar Singh on 31/03/26.
//

import SwiftUI

struct XDismissButtonLabel: View {
    var body: some View {
        ZStack{
            Circle()
                .foregroundColor(.white)
                .frame(width: 30, height: 30)
                .opacity(0.6)
            
            Image(systemName: "xmark")
                .imageScale(.small)
                .frame(width: 44, height: 44)
                .foregroundColor(.black)
        }
    }
}

#Preview {
    XDismissButtonLabel()
}
