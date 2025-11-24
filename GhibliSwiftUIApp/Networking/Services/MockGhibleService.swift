//
//  MockGhibleService.swift
//  GhibliSwiftUIApp
//
//  Created by Авазбек Надырбек уулу on 11/24/25.
//

import Foundation

struct MockGhibleService: GhibliService {

    private struct SampleData: Decodable {
        let films: [Film]
        let people: [Person]
    }
    
    private func loadData() throws -> SampleData {
        guard let url = Bundle.main.url(forResource: "SampleData", withExtension: "json") else {
            fatalError("Missing test data file")
        }
        do {
            let data = try Data(contentsOf: url)
            return try JSONDecoder().decode(SampleData.self, from: data)
        } catch let error as DecodingError {
            throw APIError.decodingError(error)
        } catch {
            throw APIError.networkError(error)
        }
    }
    // MARK: - Protocol conformance
    func fetchFilms() async throws -> [Film] {
        
        let data = try loadData()
        
        return data.films
    }
    
    func fetchPerson(from URLString: String) async throws -> Person {
        let data = try loadData()
        
        return data.people.first!
    }
    
    // MARK: -> Preview/testing only
    func fetchFilm() -> Film {
        let data = try! loadData()
        return data.films.first!
    }
    
}
