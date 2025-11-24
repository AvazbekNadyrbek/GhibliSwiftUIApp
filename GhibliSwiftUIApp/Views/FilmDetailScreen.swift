//
//  FilmDetailScreen.swift
//  GhibliSwiftUIApp
//
//  Created by Авазбек Надырбек уулу on 11/24/25.
//

import SwiftUI

struct FilmDetailScreen: View {
    
    let film: Film
    @State private var viewModel = FilmDetailViewModel()
    
    var body: some View {
        VStack(alignment: .leading) {
            Text(film.title)
            
            Divider()
            
            Text("Characters")
                .font(.title3)
            
            switch viewModel.state {
            case .idle:
                EmptyView()
            case .loading:
                ProgressView()
            case .loaded(let people):
                ForEach(people) { person in
                    Text(person.name)
                }
            case .error(let error):
                Text(error)
                    .foregroundStyle(.red)
                // show people
            }
        }
        .padding()
        .task {
            await viewModel.fetch(for: film)
        }
    }
}

#Preview {
    FilmDetailScreen(film: Film.example)
}
