//
//  MockRemoteDataSource.swift
//  WisataID
//
//  Created by ais on 24/11/26.
//

import Combine
import Data
@testable import WisataID

final class MockRemoteDataSource: RemoteDataSourceProtocol {
    var destinations: [TourismResponse] = []
    var destinationsError: Error?

    var destination: TourismResponse?
    var destinationError: Error?
    var receivedDestinationID: Int?

    var searchResults: [TourismResponse] = []
    var searchError: Error?
    var receivedSearchQuery: String?

    func getDestinations() -> AnyPublisher<[TourismResponse], Error> {
        if let destinationsError {
            return Fail(error: destinationsError)
                .eraseToAnyPublisher()
        }

        return Just(destinations)
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }

    func getDestination(id: Int) -> AnyPublisher<TourismResponse, Error> {
        receivedDestinationID = id

        if let destinationError {
            return Fail(error: destinationError)
                .eraseToAnyPublisher()
        }

        guard let destination else {
            return Fail(error: MockError.notImplemented)
                .eraseToAnyPublisher()
        }

        return Just(destination)
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }

    func searchDestinations(query: String) -> AnyPublisher<[TourismResponse], Error> {
        receivedSearchQuery = query

        if let searchError {
            return Fail(error: searchError)
                .eraseToAnyPublisher()
        }

        return Just(searchResults)
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }
}

private enum MockError: Error {
    case notImplemented
}
