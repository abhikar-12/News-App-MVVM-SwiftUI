//
//  APIService.swift
//  News App
//
//  Created by Abhishek Kusalkar on 31/05/26.
//

import Foundation

class APIService {
    
    static let shared = APIService()
    
    private init() {}
    
    // Generic function
    func fetchData<T: Codable>(
        from urlString: String,
        type: T.Type
    ) async throws -> T {
        
        // 1. Validate URL
        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }
        
        // 2. Fetch data
        let (data, response) = try await URLSession.shared.data(from: url)
        
        // 3. Check response status
        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }
        
        // 4. Check status code
        guard 200...299 ~= httpResponse.statusCode else {
            throw URLError(.badServerResponse)
        }
        
        // 5. Decode JSON
        return try JSONDecoder().decode(T.self, from: data)
    }
}
