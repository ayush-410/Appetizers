//
//  AppetizerViewModel.swift
//  Appetizers
//
//  Created by Ayush Kumar Singh on 28/03/26.
//

import SwiftUI
import Combine

final class AppetizerListViewModel: ObservableObject {
    
    @Published var appetizers: [Appetizer] = []
    @Published var alertItem: AlertItem? = nil
    @Published var showLoader: Bool = false
    
    func getAppetizers() {
        showLoader = true
        NetworkManager.shared.getAppetizers { [weak self] result in
            guard let self else { return }
            DispatchQueue.main.async {
                self.showLoader = false
                switch result {
                case .success(let appetizers):
                    self.appetizers = appetizers
                    
                case .failure(let error):
                    switch error {
                    case .invalidURL:
                        self.alertItem = AlertContext.invalidURL
                        
                    case .invalidResponse:
                        self.alertItem = AlertContext.invalidResponse
                        
                    case .invalidData:
                        self.alertItem = AlertContext.invalidData
                        
                    case .unableToComplete:
                        self.alertItem = AlertContext.unableToComplete
                    }
                }
            }
        }
    }
}
