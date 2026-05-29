//
//  LoginView.swift
//  SWIFTUI
//
//  Created by Lakshman on 26/05/26.
//

import SwiftUI

struct LoginView: View {
    
    @StateObject var loginArray = LoginViewModel()
    
    var body: some View {
        
        NavigationStack {
            
            ZStack {
                // MARK: Background Color
                Color.blue.opacity(0.1)
                    .ignoresSafeArea()
                
                VStack(spacing: 20) {
                    
                    Text("Login")
                        .font(.largeTitle)
                        .bold()
                        .padding(.top, 40)
                    
                    HStack {
                        Text("Left")
                        Spacer().frame(width: 10) // adds 20pt space
                        Text("Right")
                    }

                    TextField(
                        "Enter Mobile Number",
                        text: $loginArray.mobileNumber
                    )
                    .keyboardType(.numberPad)
                    .padding()
                    .overlay(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.gray, lineWidth: 1)
                    )
                    .onChange(of: loginArray.mobileNumber) { newValue in
                        
                        loginArray.mobileNumber = newValue.filter { $0.isNumber }
                        
                        if loginArray.mobileNumber.count > 10 {
                            
                            loginArray.mobileNumber = String(
                                loginArray.mobileNumber.prefix(10)
                            )
                        }
                    }
                    
                    Button {
                        
                        loginArray.loginValidation()
                        
                    } label: {
                        
                        Text("Submit")
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                        
                            .bold()
                            .padding()
                            .background(
                                loginArray.mobileNumber.count == 10 ?
                                Color.cyan :
                                    Color.gray
                            )
                            .cornerRadius(10)
                    }
                    .disabled(loginArray.mobileNumber.count != 10)
                    
                    if loginArray.isLoading {
                        
                        ProgressView()
                    }
                    
                    Spacer()
                }
                .padding()
                .navigationDestination(isPresented: $loginArray.navigateToOTP) {
                    
                    // VerifyOTPView()
                }
                .alert(loginArray.alertMessage, isPresented: $loginArray.showAlert) {
                    
                    Button("OK") {}
                }
            }
        }
    }
}

//import SwiftUI
//
//struct LoginView: View {
//    
//    @StateObject var loginArray = LoginViewModel()
//    
//    var body: some View {
//        
//        NavigationStack {
//            
//            ZStack {
//                
//                // MARK: Background Color
//                
//                Color.blue.opacity(0.1)
//                    .ignoresSafeArea()
//                
//                VStack(spacing: 20) {
//                    
//                    Text("Login")
//                        .font(.largeTitle)
//                        .bold()
//                        .padding(.top, 50)
//                    
//                    TextField(
//                        "Enter Mobile Number",
//                        text: $loginArray.mobileNumber
//                    )
//                    .keyboardType(.numberPad)
//                    .padding()
//                    .background(Color.white)
//                    .cornerRadius(10)
//                    .overlay(
//                        RoundedRectangle(cornerRadius: 10)
//                            .stroke(Color.gray, lineWidth: 1)
//                    )
//                    .onChange(of: loginArray.mobileNumber) { newValue in
//                        
//                        loginArray.mobileNumber = newValue.filter { $0.isNumber }
//                        
//                        if loginArray.mobileNumber.count > 10 {
//                            
//                            loginArray.mobileNumber = String(
//                                loginArray.mobileNumber.prefix(10)
//                            )
//                        }
//                    }
//                    
//                    Button {
//                        
//                        loginArray.loginValidation()
//                        
//                    } label: {
//                        
//                        Text("Submit")
//                            .foregroundColor(.white)
//                            .frame(maxWidth: .infinity)
//                            .padding()
//                            .background(
//                                loginArray.mobileNumber.count == 10 ?
//                                Color.blue :
//                                Color.gray
//                            )
//                            .cornerRadius(10)
//                    }
//                    .disabled(loginArray.mobileNumber.count != 10)
//                    
//                    // MARK: List
//                    
//                    List(loginArray.mobileList, id: \.self) { item in
//                        
//                        Text(item)
//                    }
//                    .frame(height: 250)
//                    .scrollContentBackground(.hidden)
//                    .background(Color.white)
//                    .cornerRadius(10)
//                    
//                    if loginArray.isLoading {
//                        
//                        ProgressView()
//                    }
//                    
//                    Spacer()
//                }
//                .padding()
//            }
//            .navigationDestination(isPresented: $loginArray.navigateToOTP) {
//                
//                // VerifyOTPView()
//            }
//            .alert(loginArray.alertMessage, isPresented: $loginArray.showAlert) {
//                
//                Button("OK") {}
//            }
//        }
//    }
//}
