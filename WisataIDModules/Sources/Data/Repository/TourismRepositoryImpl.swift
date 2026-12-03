//
//  TourismRepositoryImpl.swift
//  WisataID
//
//  Created by ais on 19/11/26.
//

import Combine
import Foundation
import WisataIDCore

public final class TourismRepositoryImpl: TourismRepository {
    private let remoteDataSource: RemoteDataSourceProtocol

    public init(
        remoteDataSource: RemoteDataSourceProtocol
    ) {
        self.remoteDataSource = remoteDataSource
    }

    public func getDestinations() -> AnyPublisher<[TourismModel], Error> {
        return remoteDataSource.getDestinations()
            .map {
                TourismMapper.mapTourismResponsesToDomains(input: $0)
            }
            .eraseToAnyPublisher()
    }

    public func getDestination(id: Int) -> AnyPublisher<TourismModel, Error> {
        return remoteDataSource.getDestination(id: id)
            .tryMap {
                try TourismMapper.mapTourismResponseToDomain(input: $0)
            }
            .eraseToAnyPublisher()
    }

    public func searchDestinations(query: String) -> AnyPublisher<[TourismModel], Error> {
        return remoteDataSource.searchDestinations(query: query)
            .map {
                TourismMapper.mapTourismResponsesToDomains(input: $0)
            }
            .eraseToAnyPublisher()
    }
}
