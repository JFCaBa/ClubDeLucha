//
//  RealNotificationService.swift
//  ClubDeLucha
//
//  Created by Jose on 05/03/2026.
//

import Foundation

final class RealNotificationService: NotificationServiceProtocol {
    private let apiService: APIServiceProtocol
    
    init(apiService: APIServiceProtocol) {
        self.apiService = apiService
    }
    
    func registerDeviceToken(_ token: String) async throws {
        // First we need to update APIEndpoint to support this
        // But for now, let's assume we'll update it later
        let _: EmptyResponse = try await apiService.request(.registerDeviceToken(token))
    }
}
