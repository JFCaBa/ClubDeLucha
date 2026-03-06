//
//  NotificationServiceProtocol.swift
//  ClubDeLucha
//
//  Created by Jose on 05/03/2026.
//

import Foundation

protocol NotificationServiceProtocol {
    func registerDeviceToken(_ token: String) async throws
}
