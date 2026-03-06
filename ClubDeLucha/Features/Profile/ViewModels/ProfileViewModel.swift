//
//  ProfileViewModel.swift
//  ClubDeLucha
//
//  Created by Jose on 05/03/2026.
//

import Foundation

@MainActor
final class ProfileViewModel: ObservableObject {
    @Published private(set) var profile: Profile?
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
            // We use apiService directly to fetch because the protocol only had update
            profile = try await apiService.request(.profile)
        } catch {
            self.error = error.localizedDescription
        }
        
        isLoading = false
    }
}
