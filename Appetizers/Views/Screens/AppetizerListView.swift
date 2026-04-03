//
//  AppetizerListView.swift
//  Appetizers
//
//  Created by Ayush Kumar Singh on 10/02/26.
//

import SwiftUI

struct AppetizerListView: View {
    
    @StateObject var viewModel = AppetizerListViewModel()
    @State private var isShowingDetail: Bool = false
    @State private var selectedAppetizer: Appetizer = MockData.mockAppetizer
    
    var body: some View {
        ZStack {
            NavigationStack {
                    List(viewModel.appetizers){
                        appetizer in
                        AppetizerListCell(appetizer: appetizer)
                            .listRowSeparator(.hidden)
                            .onTapGesture {
                                selectedAppetizer = appetizer
                                isShowingDetail.toggle()
                            }
                    }
                    .navigationTitle("🍟 Appetizers")
                    .listStyle(.plain)
                    .disabled(isShowingDetail)
            }
            .onAppear{
                viewModel.getAppetizers()
            }
            .blur(radius: isShowingDetail ? 20 : 0)
            
            if isShowingDetail {
                AppetizerDetailView(appetizer: selectedAppetizer, isShowingDetail: $isShowingDetail)
            }
            
            if viewModel.showLoader {
                LoadingView()
            }
        }
        .alert(item: $viewModel.alertItem) { alertItem in
            Alert(title: alertItem.title, message: alertItem.message, dismissButton: alertItem.dismissButton)
        }
    }
}

#Preview {
    AppetizerListView()
}
