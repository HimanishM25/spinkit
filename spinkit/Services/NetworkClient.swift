//
//  NetworkClient.swift
//  spinkit
//
//  Created by Himanish Work on 09/12/25.
//

import Foundation

struct NetworkClient {
    
    private let decoder: JSONDecoder
    
    init() {
        let decoder = JSONDecoder()
            // Crucial: Handle snake_case from Spotify automatically
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        self.decoder = decoder
    }
    
    private func performRequest<T: Decodable>(
        url: URL,
        method: String,
        headers: [String: String],
        body: Data?
    ) async throws -> T {
        
        var request = URLRequest(url: url)
        request.httpMethod = method
        request.httpBody = body
        
        headers.forEach { key, value in
            request.setValue(value, forHTTPHeaderField: key)
        }
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }
        
        guard (200...299).contains(httpResponse.statusCode) else {
            print("Server error: \(httpResponse.statusCode)")
            throw NetworkError.serverError(statusCode: httpResponse.statusCode)
        }
        
        do {
            return try decoder.decode(T.self, from: data)
        } catch {
                // Debugging helper
            if let responseString = String(data: data, encoding: .utf8) {
                print("--- DECODING FAILED ---")
                print(responseString)
            }
            print("Decoding Error: \(error)")
            throw NetworkError.decodingError(error)
        }
    }
    
        // Public Methods
    func get<T: Decodable>(url: URL, headers: [String: String] = [:]) async throws -> T {
        return try await performRequest(url: url, method: "GET", headers: headers, body: nil)
    }
    
    func post<T: Decodable>(url: URL, headers: [String: String] = [:], body: Data?) async throws -> T {
        return try await performRequest(url: url, method: "POST", headers: headers, body: body)
    }
}

enum NetworkError: Error {
    case invalidURL
    case invalidResponse
    case serverError(statusCode: Int)
    case decodingError(Error)
    case authFailed(String)
}
