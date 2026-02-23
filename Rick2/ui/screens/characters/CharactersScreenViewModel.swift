//
//  CharactersScreenContainer.swift
//  Rick2
//
//  Created by mambo on 23/02/2026.
//
import Foundation
internal import Combine

class CharactersScreenViewModel : ObservableObject {
    private let getCharacters: GetCharactersRespository
    
    @Published var charactersState: ViewListState<Character> = .idle
    
    init(repository: GetCharactersRespository = getCharactersRepository()) {
        self.getCharacters = repository
    }
    
    func initialize() {
        fetchCharacters()
    }
    
    private func fetchCharacters(){
        Task {
            charactersState = .loading("getting characters")
            let result = await getCharacters().asViewListState { list in
                list
            }
            charactersState = result
        }
    }
}
