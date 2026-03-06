//
//  RealAuthService.swift
//  ClubDeLucha
//
//  Created by Jose on 01/11/2024.
//  Copyright © 2024 Jose Catala. All rights reserved.
//

import Combine
import Foundation

final class RealAuthService: AuthServiceProtocol {
    private let apiService: APIServiceProtocol
    private let tokenManager: TokenManaging
    
    init(apiService: APIServiceProtocol, tokenManager: TokenManaging) {
        self.apiService = apiService
        self.tokenManager = tokenManager
    }
    
    func login(phoneNumber: String) -> AnyPublisher<Void, Error> {
        Future { promise in
            Task {
                do {
                    try await self.apiService.requestWithEmptyResponse(.login(phone: phoneNumber))
                    promise(.success(()))
                } catch {
                    promise(.failure(error))
                }
            }
        }
        .eraseToAnyPublisher()
    }

    func verifyOTP(phoneNumber: String, code: String) -> AnyPublisher<Void, Error> {
        Future { promise in
            Task {
                do {
                    let response: LoginResponse = try await self.apiService.request(.verifyOTP(phone: phoneNumber, code: code))
                    // For now, Symfony only returns one token. We'll use it as both access and refresh for compatibility with TokenManager
                    self.tokenManager.update(accessToken: response.token, refreshToken: response.token)
                    promise(.success(()))
                } catch {
                    promise(.failure(error))
                }
            }
        }
        .eraseToAnyPublisher()
    }
}
