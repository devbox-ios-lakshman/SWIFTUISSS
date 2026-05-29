//
//  LoginDataModel.swift
//  SWIFTUI
//
//  Created by Lakshman on 26/05/26.
//

import Foundation

struct LoginDataModel: Codable {
    
    let success: Bool
    let message: String
    let data: LoginUserData?
    let error: String?
    let code: Int?
}

struct LoginUserData: Codable {
    
    let mobileNumber: String
    let businessName: String
    let businessId: Int
    let userId: String
    let isNewUser: Bool
    let isVerified: Bool
    let timestamp: String
    let otp: String?
    
    enum CodingKeys: String, CodingKey {
        
        case mobileNumber
        case businessName
        case businessId
        case userId
        case isNewUser
        case isVerified
        case timestamp
        case otp
    }
    
    init(from decoder: Decoder) throws {
        
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        mobileNumber = try container.decode(String.self, forKey: .mobileNumber)
        businessName = try container.decode(String.self, forKey: .businessName)
        
        // MARK: - Business ID
        
        if let idInt = try? container.decode(Int.self, forKey: .businessId) {
            
            businessId = idInt
            
        } else if let idString = try? container.decode(String.self, forKey: .businessId),
                  let idInt = Int(idString) {
            
            businessId = idInt
            
        } else {
            
            businessId = 0
        }
        
        userId = try container.decode(String.self, forKey: .userId)
        isNewUser = try container.decode(Bool.self, forKey: .isNewUser)
        isVerified = try container.decode(Bool.self, forKey: .isVerified)
        timestamp = try container.decode(String.self, forKey: .timestamp)
        
        otp = try? container.decode(String.self, forKey: .otp)
    }
}
