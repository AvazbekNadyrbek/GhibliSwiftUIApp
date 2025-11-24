//
//  GhibliService.swift
//  GhibliSwiftUIApp
//
//  Created by Авазбек Надырбек уулу on 11/24/25.
//

import Foundation

protocol GhibliService {
    func fetchFilms() async throws -> [Film]
    func fetchPeople(from URLString: String) async throws -> Person
}
