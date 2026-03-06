//
//  ProfileViewModel.swift
//  ClubDeLucha
//
//  Created by Jose on 06/03/2026.
//  Copyright © 2024 Jose Catala. All rights reserved.
//

import Foundation

@MainActor
final class ProfileViewModel: ObservableObject {
    @Published var profile: Profile?
    @Published private(set) var isLoading = false
    @Published var error: String?
    
    private let profileService: ProfileServiceProtocol
    private let apiService: APIServiceProtocol
    
    init(profileService: ProfileServiceProtocol, apiService: APIServiceProtocol) {
        self.profileService = profileService
        self.apiService = apiService
        Task {
            await fetchProfile()
        }
    }
    
    func fetchProfile() async {
        isLoading = true
        error = nil
        
        do {
            profile = try await profileService.fetchProfile()
        } catch {
            self.error = error.localizedDescription
        }
        
        isLoading = false
    }
}
