//
//  CharactersScreen.swift
//  Rick2
//
//  Created by mambo on 23/02/2026.
//
import SwiftUI

struct CharactersScreen : View {
    
    @ObservedObject var viewModel = CharactersScreenViewModel()
    
    var body: some View {
        VStack {
            switch viewModel.charactersState {
            case .idle, .loading:
                ProgressView()
            case .error(let error):
                Text("\(error.localizedDescription)")
            case .empty:
                Text("No characters")
            case .notEmpty(let characters):
                List(characters){ character in
                    Text(character.name)
                }
            }
        }.onAppear { viewModel.initialize() }
    }
}

#Preview {
    CharactersScreen()
}
