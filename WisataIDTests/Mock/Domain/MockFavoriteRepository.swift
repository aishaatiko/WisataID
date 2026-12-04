//
//  MockFavoriteRepository.swift
//  WisataID
//
//  Created by ais on 24/11/26.
//

import Combine
import WisataIDCore
@testable import WisataID

final class MockFavoriteRepository: FavoriteRepository {

    var favorites: [TourismModel] = []
    var getFavoritesError: Error?

    var addFavoriteResult = true
    var addFavoriteError: Error?
    var receivedDestination: TourismModel?

    var removeFavoriteResult = true
    var removeFavoriteError: Error?
    var receivedRemoveFavoriteID: Int?

    var isFavoriteResult = true
    var isFavoriteError: Error?
    var receivedFavoriteID: Int?

    func getFavorites() -> AnyPublisher<[TourismModel], Error> {
        if let getFavoritesError {
            return Fail(error: getFavoritesError)
                .eraseToAnyPublisher()
        }

        return Just(favorites)
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }

    func addFavorite(
        _ destination: TourismModel
    ) -> AnyPublisher<Bool, Error> {
        receivedDestination = destination

        if let addFavoriteError {
            return Fail(error: addFavoriteError)
                .eraseToAnyPublisher()
        }

        return Just(addFavoriteResult)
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
