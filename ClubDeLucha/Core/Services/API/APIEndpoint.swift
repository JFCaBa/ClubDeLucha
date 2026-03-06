//
//  APIService+Endpoints.swift
//  ClubDeLucha
//
//  Created by Jose on 29/10/2024.
//  Copyright © 2024 Jose Catala. All rights reserved.
//

import Foundation

enum APIEndpoint: Endpoint {
        
    case login(phone: String)
    case verifyOTP(phone: String, code: String)
    case refreshToken
    
    case fetchQRCode
    
    case trainings(date: Date)
    case training(id: String)
    case createTraining
    case updateTraining(id: String)
    case deleteTraining(id: String)
    
    case fights
    case fight(id: String)
    case createFight
    case updateFight(id: String)
    case deleteFight(id: String)
    
    case profile
    case updateProfile
    case uploadProfileImage(Data)
    
    case initiateMonthlyFee
    
    case notifications
    case markNotificationRead(id: String)
    case deleteNotification(id: String)
    case registerDeviceToken(String)
    
    case qrCode
    
    var path: String {
        switch self {
        case .login:
            return "auth/login"
        case .verifyOTP:
            return "auth/verify"
        case .refreshToken:
            return "auth/refresh"
            
        case .fetchQRCode:
            return "qr/generate"
            
        case .trainings:
            return "trainings"
        case .training(let id):
            return "trainings/\(id)"
        case .createTraining:
            return "trainings"
        case .updateTraining(let id):
            return "trainings/\(id)"
        case .deleteTraining(let id):
            return "trainings/\(id)"
            
        case .fights:
            return "fights"
        case .fight(let id):
            return "fights/\(id)"
        case .createFight:
            return "fights"
        case .updateFight(let id):
            return "fights/\(id)"
        case .deleteFight(let id):
            return "fights/\(id)"
            
        case .profile:
            return "profile"
        case .updateProfile:
            return "profile"
        case .uploadProfileImage:
            return "profile/image"
            
        case .initiateMonthlyFee:
            return "membership-payments/initiate-monthly-fee"
            
        case .notifications:
            return "notifications"
        case .markNotificationRead(let id):
            return "notifications/\(id)/read"
        case .deleteNotification(let id):
            return "notifications/\(id)"
        case .registerDeviceToken:
            return "notifications/register-token"
            
        case .qrCode:
            return "qr-code"
        }
    }
    
    var method: HTTPMethod {
        switch self {
        case .login, .verifyOTP, .createTraining, .createFight, .uploadProfileImage, .registerDeviceToken, .initiateMonthlyFee:
            return .post
        case .updateTraining, .updateFight, .updateProfile:
            return .put
        case .deleteTraining, .deleteFight, .deleteNotification:
            return .delete
        case .markNotificationRead:
            return .patch
        default:
            return .get
        }
    }
    
    var headers: [String: String] {
        return ["Content-Type": "application/json"] // Default header
    }
    
    var body: Encodable? {
        switch self {
        case .login(let phone):
            return ["phone": phone]
            
        case .verifyOTP(let phone, let code):
            return ["phone": phone, "code": code]
            
        case .refreshToken:
            return nil
            
        case .fetchQRCode:
            return nil
            
        case .trainings:
            return nil
            
        case .training:
            return nil
            
        case .createTraining:
            return nil
            
        case .updateTraining:
            return nil
            
        case .deleteTraining:
            return nil
            
        case .fights:
            return nil
            
        case .fight:
            return nil
            
        case .createFight:
            return nil
            
        case .updateFight:
            return nil 
            
        case .deleteFight:
            return nil
            
        case .profile:
            return nil
            
        case .updateProfile:
            return nil
            
        case .uploadProfileImage(let imageData):
            return ["image": imageData.base64EncodedString()] // Sending image as base64-encoded string
            
        case .initiateMonthlyFee:
            return nil
            
        case .notifications:
            return nil
            
        case .markNotificationRead:
            return nil
            
        case .deleteNotification:
            return nil
            
        case .registerDeviceToken(let token):
            return ["token": token]
            
        case .qrCode:
            return nil
        }
    }
    
    var queryItems: [URLQueryItem]? {
        switch self {
        case .trainings(let date):
            let formatter = ISO8601DateFormatter()
            return [URLQueryItem(name: "date", value: formatter.string(from: date))]
        default:
            return nil
        }
    }
}
