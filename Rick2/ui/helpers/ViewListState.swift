//
//  ViewListState.swift
//  Rick2
//
//  Created by mambo on 23/02/2026.
//

enum ViewListState<T> {
    case idle
    case loading(String)
    case error(Error)
    case empty
    case notEmpty([T])
}

extension DataResult {
    func asViewListState<R>(block: (T) -> [R]) -> ViewListState<R> {
        
        switch self {
        case .error(let error):
            return .error(error)
        case .success(let data):
            let list = block(data)
            if list.isEmpty {
                return .empty
            } else {
                return .notEmpty(list)
            }
        }
    }
}

