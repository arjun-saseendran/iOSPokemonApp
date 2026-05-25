//
//  File.swift
//  iOSPokemonApp
//
//  Created by Arjun Saseendran on 25/05/26.
//

struct Pokemon: Codable, Identifiable {
    let id: Int
    let name: String
    let imageUrl: String
    let type: String
    let weight: Int
    let height: Int
    let attack: Int
    let defense: Int
    let description: String
}
