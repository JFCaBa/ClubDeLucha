//
//  ProfileServiceProtocol.swift
//  ClubDeLucha
//
//  Created by Jose on 06/03/2026.
//  Copyright © 2024 Jose Catala. All rights reserved.
//

import Foundation

protocol ProfileServiceProtocol {
    func fetchProfile() async throws -> Profile
    func updateProfile(_ profile: Profile) async throws -> Profile
}

// Real implementation using API service
final class ProfileService: ProfileServiceProtocol {
    private let apiService: APIServiceProtocol
    
    init(apiService: APIServiceProtocol) {
        self.apiService = apiService
    }
    
    func fetchProfile() async throws -> Profile {
        try await apiService.request(.profile)
    }
    
    func updateProfile(_ profile: Profile) async throws -> Profile {
        try await apiService.request(.updateProfile, body: profile)
    }
}

// Mock implementation for testing/preview
final class MockProfileService: ProfileServiceProtocol {
    func fetchProfile() async throws -> Profile {
        // Return mock data
        try await Task.sleep(nanoseconds: 500_000_000)
        // You'll need to return actual mock Profile data here
        fatalError("Implement mock profile data")
    }
    
    func updateProfile(_ profile: Profile) async throws -> Profile {
        // Simulate network delay
        try await Task.sleep(nanoseconds: 1_000_000_000)
        return profile
    }
}
