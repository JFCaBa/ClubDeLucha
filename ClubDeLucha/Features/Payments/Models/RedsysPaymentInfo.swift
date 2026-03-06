//
//  RedsysPaymentInfo.swift
//  ClubDeLucha
//
//  Created by Jose on 05/03/2026.
//

import Foundation

struct RedsysPaymentInfo: Codable {
    let url: String
    let parameters: String
    let signature: String
    let signatureVersion: String
    let orderId: String
}
