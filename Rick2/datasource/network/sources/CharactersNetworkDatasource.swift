//
//  CharactersNetworkDatasource.swift
//  Rick2
//
//  Created by mambo on 23/02/2026.
//

protocol CharactersNetworkDatasource {
    func callAsFunction() async -> NetworkResult<[CharacterDTO]>
}

func getCharactersNetworkDatasource(client: HttpClient = getHttpClient()) -> CharactersNetworkDatasource {
    return CharacterNetworkDatasourceImpl(client: client)
}

private class CharacterNetworkDatasourceImpl : CharactersNetworkDatasource {
    let client: HttpClient
    
    init(client: HttpClient) {
        self.client = client
    }
    
    func callAsFunction() async -> NetworkResult<[CharacterDTO]> {
        let result: NetworkResult<CharactersResponseDTO> = await client.get(route: "/character")
        switch result {
        case .Success(data: let data):
            return .Success(data: data.results)
        case .Error(error: let error):
            return .Error(error: error)
        }
    }
}
