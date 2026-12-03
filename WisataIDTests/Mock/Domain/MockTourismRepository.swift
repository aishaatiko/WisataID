//
//  MockTourismRepository.swift
//  WisataID
//
//  Created by ais on 24/11/26.
//

import Combine
import WisataIDCore
@testable import WisataID

final class MockTourismRepository: TourismRepository {

    var destinations: [TourismModel] = []
    var error: Error?
    var destination: TourismModel?
    var destinationError: Error?
    var searchResults: [TourismModel] = []
    var searchError: Error?
    var receivedSearchQuery: String?

    func getDestinations() -> AnyPublisher<[TourismModel], Error> {
        if let error {
            return Fail(error: error)
                .eraseToAnyPublisher()
        }

        return Just(destinations)
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }

    func getDestination(id: Int) -> AnyPublisher<TourismModel, Error> {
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

    func searchDestinations(query: String) -> AnyPublisher<[TourismModel], Error> {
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
