//
//  FilmsViewModel.swift
//  GhibliSwiftUIApp
//
//  Created by Авазбек Надырбек уулу on 11/24/25.
//

import Foundation
import Observation

enum APIError: LocalizedError {
    case invalidURL
    case invalidResponse
    case decodingError(Error)
    case networkError(Error)
    
    var errorDescription: String?{
        switch self {
        case .invalidURL:
            return "Invalid URL"
        case .invalidResponse:
            return "Invalid Response"
        case .decodingError(let error):
            return "Decoding Error: \(error.localizedDescription)"
        case .networkError(let error):
            return "Network Error: \(error.localizedDescription)"
        }
    }
}

@Observable
class FilmsViewModel {
    // Becaus our View can only be in ONE state at a time, we need to keep track of that state.
    enum State: Equatable {
        case idle // Not doing anything yet
        case loading // Fetching data from Internet
        case loaded([Film]) // Got the Data! Here are the films
        case error(String) // Something went wrong, here's why
    }
    
    var state: State = .idle // Can ONLY be in ONE state at a time! Either idle, loading, loaded, or Error. Never confused!
    
    var films: [Film] = []
    
    private let service: GhibliService
    
    init(service: GhibliService = DefaultGhibleService()) {
        self.service = service
    }
    
    func fetch() async {
        // Step 1: Check if we áre already doing something else. If we are, then just return!
        guard state == .idle else { return } // "Am I free to start?"
        
        // Step 2: Update state to loading
        state = .loading // Yellow light - "I'm working on it!"
        
        do {
            // Step 3: Try to fetch films
            let films = try await service.fetchFilms()
            // Step 4: success! Update state with data
            self.state = .loaded(films)
        } catch let error as APIError {
            // Step 5a: Our custom error happened
            self.state = .error(error.localizedDescription)
        } catch {
            // Step 5b: Unknown error happened
            self.state = .error("An unknown error occurred")
        }
    }
    

    
}
