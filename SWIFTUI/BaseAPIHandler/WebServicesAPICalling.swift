//
//  WebServicesAPICalling.swift
//  SWIFTUI
//
//  Created by Lakshman on 26/05/26.
//

import Foundation
import SystemConfiguration

class WebSevicesAPICalling {
    
    static let shared = WebSevicesAPICalling()
    private init() {}
  
    func ApiRequestwithAuthentication(api: String,method: String,parameters: [String: Any],
        completion: @escaping (_ data: Data?, _ response: HTTPURLResponse?, _ error: Error?) -> Void) {
        
        //Build URL
        let urlString = APIConstants.baseURL + api
        
        guard let url = URL(string: urlString) else {
            print("Invalid URL:", urlString)
            return
        }

        //Configure Request
        var request = URLRequest(url: url)
        request.httpMethod = method
        request.timeoutInterval = 30

        //Set Headers
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        
        //Add Auth Token (if available)
          if let token = AppStorage.token, !token.isEmpty {
              request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
              print("Auth Token:", token)
          }
        

        //ATTACH BODY ONLY FOR NON-GET METHODS
        if method.uppercased() != "GET", !parameters.isEmpty {
            do {
                request.httpBody = try JSONSerialization.data(withJSONObject: parameters, options: [])
            } catch {
                print("SON Serialize Error:", error)
                completion(nil, nil, error)
                return
            }
        }

        //Debug Prints
        print("API:", urlString)
        print("Params:", parameters)

        //Execute API Call
        URLSession.shared.dataTask(with: request) { data, response, error in

            //Print Raw Response
            if let data = data {
                print("Raw API Response:")
                if let jsonString = String(data: data, encoding: .utf8) {
                    print(jsonString)
                }
            }
            //Return to Caller (Main Thread)
            DispatchQueue.main.async {
                completion(data, response as? HTTPURLResponse, error)
            }

        }.resume()
    }
    
    
    //SECOND FUNCTION (IMAGE UPLOAD API)
        //ADD HERE ONLY OUTSIDE ABOVE FUNCTION
       // func uploadMultipleImages(
         //   api: String,
          //  images: [UIImage],
          //  completion: @escaping (UploadMultipleImagesResponse?, HTTPURLResponse?, Error?) -> Void
//        ) {
//
//            let urlString = APIConstants.baseURL + api
//            guard let url = URL(string: urlString) else { return }
//
//            var request = URLRequest(url: url)
//            request.httpMethod = "POST"
//
//            if let token = AppStorage.token, !token.isEmpty {
//                request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
//            }
//
//            let boundary = UUID().uuidString
//            request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
//
//            var body = Data()
//
//            for image in images {
//                if let imageData = image.jpegData(compressionQuality: 0.8) {
//
//                    body.append("--\(boundary)\r\n".data(using: .utf8)!)
//                    body.append("Content-Disposition: form-data; name=\"images\"; filename=\"image.jpg\"\r\n".data(using: .utf8)!)
//                    body.append("Content-Type: image/jpeg\r\n\r\n".data(using: .utf8)!)
//                    body.append(imageData)
//                    body.append("\r\n".data(using: .utf8)!)
//                }
//            }
//
//            body.append("--\(boundary)--\r\n".data(using: .utf8)!)
//            request.httpBody = body
//
//            URLSession.shared.dataTask(with: request) { data, response, error in
//
//                guard let data = data else {
//                    completion(nil, response as? HTTPURLResponse, error)
//                    return
//                }
//
//                do {
//                    let result = try JSONDecoder().decode(UploadMultipleImagesResponse.self, from: data)
//                    completion(result, response as? HTTPURLResponse, nil)
//                } catch {
//                    completion(nil, response as? HTTPURLResponse, error)
//                }
//
//            }.resume()
//        }

    }


