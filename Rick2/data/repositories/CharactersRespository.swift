//
//  CharactersRespository.swift
//  Rick2
//
//  Created by mambo on 23/02/2026.
//

protocol GetCharactersRespository {
    func callAsFunction() async -> DataResult<[Character]>
}

func getCharactersRepository(networkDataSource: CharactersNetworkDatasource = getCharactersNetworkDatasource()) -> GetCharactersRespository {
    GetCharactersRespositoryImpl(networkDataSource: networkDataSource)
}

private class GetCharactersRespositoryImpl: GetCharactersRespository {
    let networkDataSource: CharactersNetworkDatasource
    
    init(networkDataSource: CharactersNetworkDatasource) {
        self.networkDataSource = networkDataSource
    }
    
    func callAsFunction() async -> DataResult<[Character]> {
        return await networkDataSource().asDataResult { list in
            list.map { character in
                character.asDomain()
            }
        }
    }
}
