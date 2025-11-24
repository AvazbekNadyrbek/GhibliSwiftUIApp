//
//  FilmListView.swift
//  GhibliSwiftUIApp
//
//  Created by Авазбек Надырбек уулу on 11/24/25.
//

import SwiftUI

struct FilmListView: View {
    
    //films: [Film]
    var filmsViewModel = FilmsViewModel()
    var body: some View {
        NavigationStack {
            switch filmsViewModel.state {
            case .idle:
                Text("No Films yet")
            case .loading:
                ProgressView {
                    Text("Loading")
                }
            case .loaded(let arrayFilms):
                
                List(arrayFilms) { film in
                    NavigationLink(value: film) {
                        Text(film.title)
                    }
                }
                .navigationDestination(for: Film.self) { film in
                    FilmDetailScreen(film: film)
                }
            case .error(let error):
                Text(error)
                    .foregroundStyle(Color.red)
            }
        }
        .task {
            await filmsViewModel.fetch()
        }
    }
}

#Preview {
    @State @Previewable  var vm = FilmsViewModel(service: MockGhibleService())
    FilmListView(filmsViewModel: vm)
}


