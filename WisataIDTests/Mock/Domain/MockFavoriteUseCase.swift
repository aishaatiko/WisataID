//
//  MockFavoriteUseCase.swift
//  WisataID
//
//  Created by ais on 24/11/26.
//

import Combine
import WisataIDCore
@testable import WisataID

final class MockFavoriteUseCase: FavoriteUseCase {
    var favorites: [TourismModel] = []
    var isFavoriteResult = false
    var addFavoriteResult = true
    var removeFavoriteResult = true

    var getFavoritesError: Error?
    var isFavoriteError: Error?
    var addFavoriteError: Error?
    var removeFavoriteError: Error?

    var receivedFavoriteID: Int?
    var receivedAddedDestination: TourismModel?
    var receivedRemovedFavoriteID: Int?

    func getFavorites() -> AnyPublisher<[TourismModel], Error> {
        if let getFavoritesError {
            return Fail(error: getFavoritesError)
                .eraseToAnyPublisher()
        }

        return Just(favorites)
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }

    func addFavorite(_ destination: TourismModel) -> AnyPublisher<Bool, Error> {
        receivedAddedDestination = destination

        if let addFavoriteError {
            return Fail(error: addFavoriteError)
                .eraseToAnyPublisher()
        }

        return Just(addFavoriteResult)
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }

    func removeFavorite(id: Int) -> AnyPublisher<Bool, Error> {
        receivedRemovedFavoriteID = id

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
