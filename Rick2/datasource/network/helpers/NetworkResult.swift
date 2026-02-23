//
//  Untitled.swift
//  Rick2
//
//  Created by mambo on 23/02/2026.
//

enum NetworkResult<T> {
    case Error(error: Error)
    case Success(data: T)
}
