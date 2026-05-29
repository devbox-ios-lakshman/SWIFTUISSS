//
//  AppStorage.swift
//  SWIFTUI
//
//  Created by Lakshman on 26/05/26.
//

import Foundation

class AppStorage {
    
    private init() {}
    
    static var mobileNumber: String? {
        get {
            UserDefaults.standard.string(forKey: "mobileNumber")
        }
        set {
            UserDefaults.standard.set(newValue, forKey: "mobileNumber")
        }
    }
    
    static var businessName: String? {
        get {
            UserDefaults.standard.string(forKey: "businessName")
        }
        set {
            UserDefaults.standard.set(newValue, forKey: "businessName")
        }
    }
    
    static var businessId: Int? {
        get {
            UserDefaults.standard.object(forKey: "businessId") as? Int
        }
        set {
            UserDefaults.standard.set(newValue, forKey: "businessId")
        }
    }
    
    static var userId: String? {
        get {
            UserDefaults.standard.string(forKey: "userId")
        }
        set {
            UserDefaults.standard.set(newValue, forKey: "userId")
        }
    }
    
    static var token: String? {
        get {
            UserDefaults.standard.string(forKey: "token")
        }
        set {
            UserDefaults.standard.set(newValue, forKey: "token")
        }
    }
    
    static func clearAll() {
        
        mobileNumber = nil
        businessName = nil
        businessId = nil
        userId = nil
        token = nil
    }
}
