//
//  FimDetailViewModel.swift
//  GhibliSwiftUIApp
//
//  Created by Авазбек Надырбек уулу on 11/24/25.
//

import Foundation
import Observation


@Observable
final class FilmDetailViewModel {
    
    // Becaus our View can only be in ONE state at a time, we need to keep track of that state.
    enum State: Equatable {
        case idle // Not doing anything yet
        case loading // Fetching data from Internet
        case loaded([Person]) // Got the Data! Here are the films
        case error(String) // Something went wrong, here's why
    }
    
    var state: State = .idle
    var people: [Person] = []
    
    private let service: GhibliService
    
    init(service: GhibliService = DefaultGhibleService()) {
        self.service = service
    }
    
    func fetch(for film: Film) async{
        
        // guard state == .idle else { return }
        guard state != .loading else { return }
        
        state = .loading
        
        var loadedPeople: [Person] = []
        
        
        do {
            try await withThrowingTaskGroup(of: Person.self) { group in
                
                for personInfoURL in film.people {
                    group.addTask {
                        
                        return try await self.service.fetchPerson(from: personInfoURL)
                        
                    }
                }
                
                // collect all the results from the group
                
                for try await person in group {
                    loadedPeople.append(person)
                }
            }
            
            state = .loaded(loadedPeople)
            
        } catch let error as APIError {
            // Step 5a: Our custom error happened
            self.state = .error(error.localizedDescription)
        } catch {
            // Step 5b: Unknown error happened
            self.state = .error("An unknown error occurred")
        }
        
    }
    
}

import Playgrounds

#Playground {
    let service = MockGhibleService()
    let vm = FilmDetailViewModel(service: service)
    let film = service.fetchFilm()
    await vm.fetch(for: film)
    
    switch vm.state {
        case .loading: print("loading")
        case .idle: print("idle")
        case .loaded(let people):
            for person in people {
                print(person)
            }
        case .error(let error): print(error)
    }
    
    
}
