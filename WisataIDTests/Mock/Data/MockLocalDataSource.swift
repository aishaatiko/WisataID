//
//  MockLocalDataSource.swift
//  WisataID
//
//  Created by ais on 24/11/26.
//

import Combine
import Data
@testable import WisataID

final class MockLocalDataSource: LocalDataSourceProtocol {
    var favorites: [TourismEntity] = []
    var getFavoritesError: Error?

    var saveFavoriteResult = true
    var saveFavoriteError: Error?
    var receivedDestination: TourismEntity?

    var removeFavoriteResult = true
    var removeFavoriteError: Error?
    var receivedRemoveFavoriteID: Int?

    var isFavoriteResult = true
    var isFavoriteError: Error?
    var receivedFavoriteID: Int?

    func getFavorites() -> AnyPublisher<[TourismEntity], Error> {
        if let getFavoritesError {
            return Fail(error: getFavoritesError)
                .eraseToAnyPublisher()
        }

        return Just(favorites)
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }

    func saveFavorite(_ destination: TourismEntity) -> AnyPublisher<Bool, Error> {
        receivedDestination = destination

        if let saveFavoriteError {
            return Fail(error: saveFavoriteError)
                .eraseToAnyPublisher()
        }

        return Just(saveFavoriteResult)
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }

    func removeFavorite(id: Int) -> AnyPublisher<Bool, Error> {
        receivedRemoveFavoriteID = id

        if let removeFavoriteError {
            return Fail(error: removeFavoriteError)
                .eraseToAnyPublisher()
        }

        return Just(removeFavoriteResult)
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }

    func isFavorite(id: Int) -> AnyPublisher<Bool, Error> {
        receivedFavoriteID = id

        if let isFavoriteError {
            return Fail(error: isFavoriteError)
                .eraseToAnyPublisher()
        }

        return Just(isFavoriteResult)
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }
}
