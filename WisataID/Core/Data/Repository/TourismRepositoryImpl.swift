//
//  TourismRepositoryImpl.swift
//  WisataID
//
//  Created by ais on 19/11/26.
//

import Combine
import Foundation

final class TourismRepositoryImpl: TourismRepository {
    private let remoteDataSource: RemoteDataSourceProtocol

    init(
        remoteDataSource: RemoteDataSourceProtocol
    ) {
        self.remoteDataSource = remoteDataSource
    }

    func getDestinations() -> AnyPublisher<[TourismModel], Error> {
        return remoteDataSource.getDestinations()
            .map {
                TourismMapper.mapTourismResponsesToDomains(input: $0)
            }
            .eraseToAnyPublisher()
    }

    func getDestination(id: Int) -> AnyPublisher<TourismModel, Error> {
        return remoteDataSource.getDestination(id: id)
            .tryMap {
                try TourismMapper.mapTourismResponseToDomain(input: $0)
            }
            .eraseToAnyPublisher()
    }

    func searchDestinations(query: String) -> AnyPublisher<[TourismModel], Error> {
        return remoteDataSource.searchDestinations(query: query)
            .map {
                TourismMapper.mapTourismResponsesToDomains(input: $0)
            }
            .eraseToAnyPublisher()
    }
}
