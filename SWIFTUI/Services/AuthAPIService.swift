//
//  AuthAPIService.swift
//  SWIFTUI
//
//  Created by Lakshman on 26/05/26.
//

import Foundation
import UIKit

class AuthAPIService {
    
    static let shared = AuthAPIService()
    
    private init() {}
    
    //Login
    func login(api: String,parameters: [String: Any],completion: @escaping (LoginDataModel?, HTTPURLResponse?, Error?) -> Void) {
        
        WebSevicesAPICalling.shared.ApiRequestwithAuthentication(
            api: api,
            method: "POST",
            parameters: parameters) { (data, response, error) in
                
                if let data = data {
                    do {
                        let result = try JSONDecoder().decode(LoginDataModel.self, from: data)
                        completion(result, response, nil)
                    } catch {
                        print("Login Parsing Error:", error)
                        completion(nil, response, error)
                    }
                } else if let error = error {
                    print("Login API Error:", error)
                    completion(nil, response, error)
                }
            }
    }
}
    
    
