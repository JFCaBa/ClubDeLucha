//
//  TrainingServiceProtocol.swift
//  ClubDeLucha
//
//  Created by Jose on 05/03/2026.
//

import Foundation

protocol TrainingServiceProtocol {
    func fetchTrainings(for date: Date) async throws -> [Training]
}
