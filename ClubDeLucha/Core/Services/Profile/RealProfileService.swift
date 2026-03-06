//
//  RealProfileService.swift
//  ClubDeLucha
//
//  Created by Jose on 05/03/2026.
//

import Foundation

final class RealProfileService: ProfileServiceProtocol {
    private let apiService: APIServiceProtocol
    
    init(apiService: APIServiceProtocol) {
        self.apiService = apiService
    }
    
    func updateProfile(_ profile: Profile) async throws {
        let _: EmptyResponse = try await apiService.request(.updateProfile(profile))
    }
}
