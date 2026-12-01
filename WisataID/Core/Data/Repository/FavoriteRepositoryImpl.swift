//
//  FavoriteRepositoryImpl.swift
//  WisataID
//
//  Created by ais on 19/11/26.
//

import Combine
import Foundation

final class FavoriteRepositoryImpl: FavoriteRepository {
    private let localDataSource: LocalDataSourceProtocol

    init(localDataSource: LocalDataSourceProtocol) {
        self.localDataSource = localDataSource
    }

    func getFavorites() -> AnyPublisher<[TourismModel], Error> {
        return localDataSource.getFavorites()
            .map {
                TourismMapper.mapTourismEntitiesToDomains(input: $0)
            }
            .eraseToAnyPublisher()
    }

    func addFavorite(
        _ destination: TourismModel
    ) -> AnyPublisher<Bool, Error> {
        let entity = TourismMapper.mapTourismDomainToEntity(
            input: destination
        )

        return localDataSource.saveFavorite(entity)
    }

    func removeFavorite(id: Int) -> AnyPublisher<Bool, Error> {
        return localDataSource.removeFavorite(id: id)
    }

    func isFavorite(id: Int) -> AnyPublisher<Bool, Error> {
        return localDataSource.isFavorite(id: id)
    }
}
