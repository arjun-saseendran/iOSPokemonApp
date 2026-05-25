//
//  PokemonViewModel.swift
//  iOSPokemonApp
//
//  Created by Arjun Saseendran on 25/05/26.
//

import SwiftUI
import Foundation
import Combine

class PokemonViewModel: ObservableObject {
    @Published var pokemon = [Pokemon]()
    
    let baseURL = "https://pokedex-bb36f.firebaseio.com/pokemon.json"
    
    init(){
        fetchData()
    }
    
    func fetchData(){
        guard let url = URL(string: baseURL) else {return}
        
        URLSession.shared.dataTask(with: url){
            (data, response, error) in
            
            guard let data = data?.parseData(removeString: "null,") else { return}
            
            guard let pokemon = try? JSONDecoder().decode([Pokemon].self, from: data) else {return}
            DispatchQueue.main.async {
                self.pokemon = pokemon
            }
        }.resume()
        
    }
    
    func backgroundColor(forType type: String) -> UIColor {
            switch type {
            case "fire": return .orange
            case "poison": return .purple
            case "water": return .blue
            case "electric": return .yellow
            case "psychic": return .brown
            case "normal": return .magenta
            case "ground": return .green
            case "flying": return .cyan
            case "fairy": return .systemTeal
            default: return .systemPink
            }
        }
    
}

extension Data {
    func parseData(removeString string: String) -> Data? {
        let dataAsString = String(data: self, encoding: .utf8)
        let parseDataString = dataAsString?.replacingOccurrences(of: string, with: "")
        
        guard let data = parseDataString?.data(using: .utf8) else {
            return nil
        }
        return data
    }
}
