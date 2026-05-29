//
//  LoginViewModel.swift
//  SWIFTUI
//
//  Created by Lakshman on 26/05/26.
//

import Foundation
import Combine

class LoginViewModel: ObservableObject {
    
    @Published var mobileNumber = ""
    @Published var showAlert = false
    @Published var alertMessage = ""
    @Published var isLoading = false
    @Published var navigateToOTP = false
//    @Published var mobileList: [String] = [
//        "9876543210",
//        "9999999999",
//        "8888888888",
//        "7777777777"
//    ]
    
    // MARK: - Validation
    
    func loginValidation() {
        
        guard !mobileNumber.isEmpty else {
            
            alertMessage = "Please enter mobile number"
            showAlert = true
            return
        }
        
        guard mobileNumber.count == 10 else {
            
            alertMessage = "Please enter valid 10 digit mobile number"
            showAlert = true
            return
        }
        
        if let first = mobileNumber.first,
           !["6","7","8","9"].contains(String(first)) {
            
            alertMessage = "Please enter valid mobile number"
            showAlert = true
            return
        }
        
        callLoginAPI()
    }
    
    // MARK: - Login API
    
    func callLoginAPI() {
        
        isLoading = true
        
        let params: [String: Any] = ["mobileNumber": mobileNumber]
        
        AuthAPIService.shared.login(api: APIConstants.login,parameters: params) { [weak self] model, response, error in
            
            guard let self = self else { return }
            
            self.isLoading = false
            
            // MARK: Error
            
            if let error = error {
                
                self.alertMessage = error.localizedDescription
                self.showAlert = true
                return
            }
            
            // MARK: Model Nil
            
            guard let model = model else {
                
                self.alertMessage = "Something went wrong. Please try again."
                self.showAlert = true
                return
            }
            
            // MARK: Success
            
            if model.success {
                
                AppStorage.mobileNumber = model.data?.mobileNumber
                AppStorage.businessName = model.data?.businessName
                AppStorage.businessId = model.data?.businessId
                AppStorage.userId = model.data?.userId
                
                // Navigate
                
                self.navigateToOTP = true
                
            } else {
                
                self.alertMessage = model.message
                self.showAlert = true
            }
        }
    }
}
