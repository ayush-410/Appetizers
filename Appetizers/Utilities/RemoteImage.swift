//
//  RemoteImage.swift
//  Appetizers
//
//  Created by Ayush Kumar Singh on 30/03/26.
//

import SwiftUI
import Combine

class ImageLoader: ObservableObject {
    
    @Published var image: Image? = nil
    
    func load(from url: String) {
        
        NetworkManager.shared.downloadImage(fromURLString: url) { uiImage in
            guard let uiImage = uiImage else { return }
            
            DispatchQueue.main.async {
                self.image = Image(uiImage: uiImage)
            }
        }
    }
}

struct RemoteImage: View {
    
    var image: Image? = nil
    
    var body: some View {
        image?.resizable() ?? Image("food-placeholder").resizable()
    }
}

struct AppetizerRemoteImage: View {
    
    @StateObject var imageLoader = ImageLoader()
    let urlString: String
    
    var body: some View {
        RemoteImage(image: imageLoader.image)
            .onAppear {
                imageLoader.load(from: urlString)
            }
    }
}


