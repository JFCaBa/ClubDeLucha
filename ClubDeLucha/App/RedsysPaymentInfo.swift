//
//  RedsysPaymentInfo.swift
//  ClubDeLucha
//
//  Created by Jose on 06/03/2026.
//  Copyright © 2024 Jose Catala. All rights reserved.
//

import Foundation

struct RedsysPaymentInfo: Codable {
    let merchantParameters: String
    let signature: String
    let signatureVersion: String
    let merchantURL: String
    
    enum CodingKeys: String, CodingKey {
        case merchantParameters = "Ds_MerchantParameters"
        case signature = "Ds_Signature"
        case signatureVersion = "Ds_SignatureVersion"
        case merchantURL = "merchant_url"
    }
}
