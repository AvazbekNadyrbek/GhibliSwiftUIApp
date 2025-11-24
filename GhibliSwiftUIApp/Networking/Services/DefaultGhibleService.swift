//
//  DefaultGhibleService.swift
//  GhibliSwiftUIApp
//
//  Created by Авазбек Надырбек уулу on 11/24/25.
//

import Foundation

struct DefaultGhibleService: GhibliService {
    
    
    func fetch<T: Decodable>(from URLString: String, _ type: T.Type ) async throws -> T {
        guard let url = URL(string: URLString) else {
            throw APIError.invalidURL // Stop! Bad URL!
        }
        do {
            // Try to download data
            let (data, response) = try await URLSession.shared.data(from: url)
            // Guard 2: Check server responded with sucess 200-300 status code
            guard let httpResponse = response as? HTTPURLResponse, (200...300).contains(httpResponse.statusCode) else {
                throw APIError.invalidResponse // Stop! Server said no!
            }
            // Try to convert JSON data into [Film] struct
            return try JSONDecoder().decode(type, from: data)
            
        } catch let error as DecodingError{
            // Json structure doesn't match Film struct
            throw APIError.decodingError(error)
        } catch let error as URLError {
            // Network problems (no internet, timeout, etc)
            throw APIError.networkError(error)
        }
    }
    
    // Service only hold pure Swift code, any mutable state, that can change in run time
    // just a pure function with in-out paramethers
    func fetchFilms() async throws -> [Film] {
        
        let url = "https://ghibliapi.vercel.app/films"
        return try await fetch(from: url, [Film].self)
        // Guard 1: Check URL is valid
        guard let url = URL(string: "https://ghibliapi.vercel.app/films") else {
            throw APIError.invalidURL // Stop! Bad URL!
        }
        
        do {
            // Try to download data
            let (data, response) = try await URLSession.shared.data(from: url)
            // Guard 2: Check server responded with sucess 200-300 status code
            guard let httpResponse = response as? HTTPURLResponse, (200...300).contains(httpResponse.statusCode) else {
                throw APIError.invalidResponse // Stop! Server said no!
            }
            // Try to convert JSON data into [Film] struct
            return try JSONDecoder().decode([Film].self, from: data)
            
        } catch let error as DecodingError{
            // Json structure doesn't match Film struct
            throw APIError.decodingError(error)
        } catch let error as URLError {
            // Network problems (no internet, timeout, etc)
            throw APIError.networkError(error)
        }
        
        
    }
    
    func fetchPeople(from URLString: String) async throws -> Person {
        <#code#>
    }
    
}

