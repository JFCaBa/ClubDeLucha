//
//  PaymentsViewModel.swift
//  ClubDeLucha
//
//  Created by Jose on 29/10/2024.
//  Copyright © 2024 Jose Catala. All rights reserved.
//

import Combine
import Foundation

@MainActor
final class PaymentsViewModel: ObservableObject {
    @Published private(set) var subscription: Subscription?
    @Published private(set) var isLoading = false
    @Published var error: String?
    @Published var paymentInfo: RedsysPaymentInfo?
    @Published var showPaymentSheet = false
    
    private let apiService: APIServiceProtocol
    
    init(apiService: APIServiceProtocol = DependencyContainer.shared.makeAPIService()) {
        self.apiService = apiService
    }
    
    func fetchSubscription() async {
        isLoading = true
        defer { isLoading = false }
        
        // Mock data
        subscription = Subscription(
            currentPeriod: Date(),
            nextPayment: Date().addingTimeInterval(30 * 24 * 3600),
            amount: 49.99,
            status: .active
        )
    }
    
    func handlePayment() async {
        isLoading = true
        error = nil
        
        do {
            paymentInfo = try await apiService.request(.initiateMonthlyFee)
            showPaymentSheet = true
        } catch {
            self.error = error.localizedDescription
        }
        
        isLoading = false
    }
}
