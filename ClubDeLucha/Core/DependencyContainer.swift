//
//  DependencyContainer.swift
//  ClubDeLucha
//
//  Created by Jose on 01/11/2024.
//  Copyright © 2024 Jose Catala. All rights reserved.
//

import Foundation

final class DependencyContainer {
    static let shared = DependencyContainer()
    
    private let apiService: APIServiceProtocol
    private let tokenManager: TokenManaging
    
    private init() {
        let keychain = Keychain()
        let tokenManager = TokenManager(keychain: keychain)
        self.tokenManager = tokenManager
        self.apiService = APIService(tokenManager: tokenManager)
    }
    
    func makeAuthService() -> AuthServiceProtocol {
        RealAuthService(apiService: apiService, tokenManager: tokenManager)
    }
    
    func makeQRCodeService() -> QRCodeServiceProtocol {
        RealQRCodeService(apiService: apiService)
    }

    func makeTrainingService() -> TrainingServiceProtocol {
        RealTrainingService(apiService: apiService)
    }

    func makeFightService() -> FightServiceProtocol {
        RealFightService(apiService: apiService)
    }

    func makeProfileService() -> ProfileServiceProtocol {
        ProfileService(apiService: apiService)
    }

    @MainActor func makeProfileViewModel() -> ProfileViewModel {
        ProfileViewModel(profileService: makeProfileService(), apiService: apiService)
    }

    @MainActor func makeEditProfileViewModel() -> EditProfileViewModel {
        EditProfileViewModel(profileService: makeProfileService(), apiService: apiService)
    }

    func makeNotificationService() -> NotificationServiceProtocol {
        RealNotificationService(apiService: apiService)
    }

    func makeAPIService() -> APIServiceProtocol {
        apiService
    }
}
