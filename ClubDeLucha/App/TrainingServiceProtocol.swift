//
//  TrainingServiceProtocol.swift
//  ClubDeLucha
//
//  Created by Jose on 06/03/2026.
//  Copyright © 2024 Jose Catala. All rights reserved.
//

import Foundation

protocol TrainingServiceProtocol {
    func fetchTrainings(for date: Date) async throws -> [Training]
    func fetchTraining(id: String) async throws -> Training
    func createTraining(_ training: Training) async throws -> Training
    func updateTraining(_ training: Training) async throws -> Training
    func deleteTraining(id: String) async throws
}

final class RealTrainingService: TrainingServiceProtocol {
    private let apiService: APIServiceProtocol
    
    init(apiService: APIServiceProtocol) {
        self.apiService = apiService
    }
    
    func fetchTrainings(for date: Date) async throws -> [Training] {
        try await apiService.request(.trainings(date: date))
    }
    
    func fetchTraining(id: String) async throws -> Training {
        try await apiService.request(.training(id: id))
    }
    
    func createTraining(_ training: Training) async throws -> Training {
        try await apiService.request(.createTraining, body: training)
    }
    
    func updateTraining(_ training: Training) async throws -> Training {
        try await apiService.request(.updateTraining(id: training.id), body: training)
    }
    
    func deleteTraining(id: String) async throws {
        try await apiService.requestWithEmptyResponse(.deleteTraining(id: id))
    }
}
