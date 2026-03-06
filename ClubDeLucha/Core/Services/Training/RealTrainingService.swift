//
//  RealTrainingService.swift
//  ClubDeLucha
//
//  Created by Jose on 05/03/2026.
//

import Foundation

final class RealTrainingService: TrainingServiceProtocol {
    private let apiService: APIServiceProtocol
    
    init(apiService: APIServiceProtocol) {
        self.apiService = apiService
    }
    
    func fetchTrainings(for date: Date) async throws -> [Training] {
        try await apiService.request(.trainings(date: date))
    }
}
