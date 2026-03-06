//
//  RealQRCodeService.swift
//  ClubDeLucha
//
//  Created by Jose on 01/11/2024.
//  Copyright © 2024 Jose Catala. All rights reserved.
//

import Foundation

final class RealQRCodeService: QRCodeServiceProtocol {
    private let apiService: APIServiceProtocol
    
    init(apiService: APIServiceProtocol) {
        self.apiService = apiService
    }
    
    func fetchQRCode() async throws -> QRCode {
        try await apiService.request(.fetchQRCode)
    }
}
