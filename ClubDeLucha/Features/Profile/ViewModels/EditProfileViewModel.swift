//
//  EditProfileViewModel.swift
//  ClubDeLucha
//
//  Created by Jose on 29/10/2024.
//  Copyright © 2024 Jose Catala. All rights reserved.
//

import Foundation

@MainActor
final class EditProfileViewModel: ObservableObject {
    @Published var name: String = ""
    @Published var location: String = ""
    @Published var weight: String = ""
    @Published private(set) var isLoading = false
    @Published var error: String?
    
    private let profileService: ProfileServiceProtocol
    private let apiService: APIServiceProtocol
    private var profileId: String = ""
    
    init(profileService: ProfileServiceProtocol, apiService: APIServiceProtocol) {
        self.profileService = profileService
        self.apiService = apiService
        Task {
            await fetchProfile()
        }
    }
    
    private func fetchProfile() async {
        isLoading = true
        do {
            let profile: Profile = try await apiService.request(.profile)
            self.profileId = profile.id
            self.name = profile.name
            self.location = profile.location
            self.weight = String(format: "%.1f", profile.weight)
        } catch {
            self.error = error.localizedDescription
        }
        isLoading = false
    }
    
    func saveProfile() async {
        isLoading = true
        error = nil
        
        do {
            let profile = Profile(
                id: profileId,
                name: name,
                location: location,
                weight: Double(weight) ?? 0,
                imageURL: nil
            )
            try await profileService.updateProfile(profile)
        } catch {
            self.error = error.localizedDescription
        }
        
        isLoading = false
    }
}
