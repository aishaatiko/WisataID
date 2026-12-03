//
//  FavoriteRepositoryImpl.swift
//  WisataID
//
//  Created by ais on 19/11/26.
//

import Combine
import Foundation
import WisataIDCore

public final class FavoriteRepositoryImpl: FavoriteRepository {
    private let localDataSource: LocalDataSourceProtocol

    public init(localDataSource: LocalDataSourceProtocol) {
        self.localDataSource = localDataSource
    }

    public func getFavorites() -> AnyPublisher<[TourismModel], Error> {
        return localDataSource.getFavorites()
            .map {
                TourismMapper.mapTourismEntitiesToDomains(input: $0)
            }
            .eraseToAnyPublisher()
    }

    public func addFavorite(
        _ destination: TourismModel
    ) -> AnyPublisher<Bool, Error> {
        let entity = TourismMapper.mapTourismDomainToEntity(
            input: destination
        )

        return localDataSource.saveFavorite(entity)
    }

    public func removeFavorite(id: Int) -> AnyPublisher<Bool, Error> {
        return localDataSource.removeFavorite(id: id)
    }

    public func isFavorite(id: Int) -> AnyPublisher<Bool, Error> {
        return localDataSource.isFavorite(id: id)
    }
}
