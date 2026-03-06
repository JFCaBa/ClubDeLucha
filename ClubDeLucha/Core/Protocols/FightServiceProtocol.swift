//
//  FightServiceProtocol.swift
//  ClubDeLucha
//
//  Created by Jose on 05/03/2026.
//

import Foundation

protocol FightServiceProtocol {
    func fetchFights() async throws -> [Fight]
}
