//
//  Alert.swift
//  Appetizers
//
//  Created by Ayush Kumar Singh on 28/03/26.
//

import SwiftUI

struct AlertItem: Identifiable {
    let id = UUID()
    let title: Text
    let message: Text
    let dismissButton: Alert.Button
}

struct AlertContext {
    static let invalidData = AlertItem(title: Text("Server Error"), message: Text("The data received from the server is invalid. Please contact support."), dismissButton: .default(Text("OK")))
    static let invalidURL = AlertItem(title: Text("Server Error"), message: Text("Invalid response from the server. Please try again later or contact support."), dismissButton: .default(Text("OK")))
    static let invalidResponse = AlertItem(title: Text("Server Error"), message: Text("There is some issue connecting with the server. If this persists, please contact support."), dismissButton: .default(Text("OK")))
    static let unableToComplete = AlertItem(title: Text("Server Error"), message: Text("Unable to complete your request at this time. Please check your internet connection."), dismissButton: .default(Text("OK")))
    static let invalidForm = AlertItem(title: Text("Invalid Form"), message: Text("Please enusre all the fields have been filled"), dismissButton: .default(Text("OK")))
    static let invalidEmail = AlertItem(title: Text("Invalid Email"), message: Text("Please ensure your email is correct"), dismissButton: .default(Text("OK")))
    static let userSaveSuccess = AlertItem(title: Text("Profile Saved"), message: Text("Profile Saved Successfully"), dismissButton: .default(Text("OK")))
    static let invalidUserData = AlertItem(title: Text("Profile Error"), message: Text("There was an error in saving or retreiving your profile "), dismissButton: .default(Text("OK")))
}
