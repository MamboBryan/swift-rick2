//
//  HttpClient.swift
//  Rick2
//
//  Created by mambo on 23/02/2026.
//

import Foundation

protocol HttpClient {
    func get<T : Decodable>(route: String) async -> NetworkResult<T>
}

func getHttpClient() -> HttpClient {
    HttpClientImpl()
}

private class HttpClientImpl : HttpClient {
    
    private let endpoint = "https://rickandmortyapi.com/api"
    
    func get<T : Decodable>(route: String) async -> NetworkResult<T> {
        do {
            guard let url = URL(string: "\(endpoint)\(route)") else {
                return .Error(error: HttpClientError.invalidURL)
            }
                        
            let (data, response) = try await URLSession.shared.data(from: url)
                        
            guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
                return .Error(error: HttpClientError.invalidResponse)
            }
            
            if let json = try? JSONSerialization.jsonObject(with: data, options: .mutableContainers),
               let jsonData = try? JSONSerialization.data(withJSONObject: json, options: .prettyPrinted) {
                print(String(decoding: jsonData, as: UTF8.self))
            } else {
                print("json data malformed")
            }
            
            let decoder = JSONDecoder()
            let value = try decoder.decode(T.self, from: data)
            return NetworkResult.Success(data: value)
            
        } catch {
            print(error)
            return NetworkResult.Error(error: error)
        }
    }
}


enum HttpClientError : Error {
    case invalidURL
    case invalidResponse
    case invalidData
}
