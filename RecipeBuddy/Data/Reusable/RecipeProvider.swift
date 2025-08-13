//
//  RecipeProvider.swift
//  RecipeBuddy
//
//  Created by Ewide Dev 5 on 13/08/25.
//

import Foundation
import SwiftData

protocol RecipeProvider {
    func request<T: Decodable>(endpoint: Endpoint) async throws -> T
    func jsonBundle<T: Decodable>(with jsonFilename: String) throws -> T
}

class RecipeDefaultProvider: RecipeProvider {
    func jsonBundle<T: Decodable>(with jsonFilename: String) throws -> T {
        guard let url = Bundle.main.url(forResource: jsonFilename, withExtension: "json") else { throw NetworkError.invalidURL }
        let data = try Data(contentsOf: url)
        let decoded = try JSONDecoder().decode(T.self, from: data)
            
        return decoded
    }
    
    func request<T: Decodable>(endpoint: Endpoint) async throws -> T {
        guard var urlComponents = URLComponents(url: endpoint.baseURL.appendingPathComponent(endpoint.path), resolvingAgainstBaseURL: true) else {
            throw NetworkError.invalidURL
        }

        if let parameters = endpoint.parameters, endpoint.method == .get {
            urlComponents.queryItems = parameters.map { URLQueryItem(name: $0.key, value: String(describing: $0.value)) }
        }

        guard let url = urlComponents.url else {
            throw NetworkError.invalidURL
        }

        var request = URLRequest(url: url)
        request.httpMethod = endpoint.method.rawValue

        if let headers = endpoint.headers {
            for (key, value) in headers {
                request.setValue(value, forHTTPHeaderField: key)
            }
        }

        if let parameters = endpoint.parameters, endpoint.method != .get {
            request.httpBody = try? JSONSerialization.data(withJSONObject: parameters, options: [])
            request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        }

        let (data, response) = try await URLSession.shared.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse, (200...299).contains(httpResponse.statusCode) else {
            throw NetworkError.invalidResponse
        }

        let decodedObject = try JSONDecoder().decode(T.self, from: data)
        return decodedObject
    }
}
