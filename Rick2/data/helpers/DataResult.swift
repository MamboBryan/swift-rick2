//
//  DataResult.swift
//  Rick2
//
//  Created by mambo on 23/02/2026.
//

enum DataResult<T> {
    case success(T)
    case error(Error)
}

extension NetworkResult {
    func asDataResult<R>(block: (T) ->R )-> DataResult<R> {
        switch self {
        case .Success(data: let data):
            return .success(block(data))
        case .Error(error: let error):
            return .error(error)
        }
    }
}

