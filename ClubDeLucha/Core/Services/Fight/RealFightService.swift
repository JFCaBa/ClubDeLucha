//
//  RealFightService.swift
//  ClubDeLucha
//
//  Created by Jose on 05/03/2026.
//

import Foundation

final class RealFightService: FightServiceProtocol {
    private let apiService: APIServiceProtocol
    
    init(apiService: APIServiceProtocol) {
        self.apiService = apiService
    }
    
    func fetchFights() async throws -> [Fight] {
        try await apiService.request(.fights)
    }
}
