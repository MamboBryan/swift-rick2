//
//  Character.swift
//  Rick2
//
//  Created by mambo on 23/02/2026.
//

struct Character : Identifiable {
    let id: Int
    let name: String
    let image: String
}

extension CharacterDTO {
    func asDomain() -> Character {
        Character(id: id, name: name, image: image)
    }
}
