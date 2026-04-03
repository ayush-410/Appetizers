//
//  AccountViewModel.swift
//  Appetizers
//
//  Created by Ayush Kumar Singh on 01/04/26.
//

import SwiftUI
import Combine

final class AccountViewModel: ObservableObject {
    
    @AppStorage("user") private var userData: Data?
    @Published var alertItem: AlertItem? = nil
    @Published var user: User = User()
    
    private func isValidForm() -> Bool {
        
        guard !user.firstName.isEmpty && !user.lastName.isEmpty && !user.email.isEmpty else {
            alertItem = AlertContext.invalidForm
            return false
        }
        
        guard user.email.isValidEmail else {
            alertItem = AlertContext.invalidEmail
            return false
        }
        return true
    }
    
    func saveChanges() {
        
        guard isValidForm() else {
            return
        }
        do {
            let data = try JSONEncoder().encode(user)
            userData = data
            alertItem = AlertContext.userSaveSuccess
        } catch {
            alertItem = AlertContext.invalidUserData
        }
    }
    
    func retrieveUser() {
        
        guard let userData = userData else { return }
        
        do {
            let decodedUser = try JSONDecoder().decode(User.self, from: userData)
            user = decodedUser
        } catch {
            alertItem = AlertContext.invalidUserData
        }
    }
}

