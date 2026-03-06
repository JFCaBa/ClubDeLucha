//
//  NotificationServiceProtocol.swift
//  ClubDeLucha
//
//  Created by Jose on 06/03/2026.
//  Copyright © 2024 Jose Catala. All rights reserved.
//

import Foundation

protocol NotificationServiceProtocol {
    func fetchNotifications() async throws -> [Notification]
    func markAsRead(id: String) async throws
    func deleteNotification(id: String) async throws
}

final class RealNotificationService: NotificationServiceProtocol {
    private let apiService: APIServiceProtocol
    
    init(apiService: APIServiceProtocol) {
        self.apiService = apiService
    }
    
    func fetchNotifications() async throws -> [Notification] {
        try await apiService.request(.notifications)
    }
    
    func markAsRead(id: String) async throws {
        try await apiService.requestWithEmptyResponse(.markNotificationRead(id: id))
    }
    
    func deleteNotification(id: String) async throws {
        try await apiService.requestWithEmptyResponse(.deleteNotification(id: id))
    }
}
