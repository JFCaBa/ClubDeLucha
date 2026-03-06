//
//  FightServiceProtocol.swift
//  ClubDeLucha
//
//  Created by Jose on 06/03/2026.
//  Copyright © 2024 Jose Catala. All rights reserved.
//

import Foundation

protocol FightServiceProtocol {
    func fetchFights() async throws -> [Fight]
    func fetchFight(id: String) async throws -> Fight
    func createFight(_ fight: Fight) async throws -> Fight
    func updateFight(_ fight: Fight) async throws -> Fight
    func deleteFight(id: String) async throws
}

final class RealFightService: FightServiceProtocol {
    private let apiService: APIServiceProtocol
    
    init(apiService: APIServiceProtocol) {
        self.apiService = apiService
    }
    
    func fetchFights() async throws -> [Fight] {
        try await apiService.request(.fights)
    }
    
    func fetchFight(id: String) async throws -> Fight {
        try await apiService.request(.fight(id: id))
    }
    
    func createFight(_ fight: Fight) async throws -> Fight {
        try await apiService.request(.createFight, body: fight)
    }
    
    func updateFight(_ fight: Fight) async throws -> Fight {
        try await apiService.request(.updateFight(id: fight.id), body: fight)
    }
    
    func deleteFight(id: String) async throws {
        try await apiService.requestWithEmptyResponse(.deleteFight(id: id))
    }
}
