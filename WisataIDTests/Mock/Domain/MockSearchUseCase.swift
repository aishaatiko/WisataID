//
//  MockSearchUseCase.swift
//  WisataID
//
//  Created by ais on 24/11/26.
//

import Combine
import WisataIDCore
@testable import WisataID

final class MockSearchUseCase: SearchUseCase {
    var destinations: [TourismModel] = []
    var error: Error?
    var receivedSearchQuery: String?

    func searchDestinations(query: String) -> AnyPublisher<[TourismModel], Error> {
        receivedSearchQuery = query

        if let error {
            return Fail(error: error)
                .eraseToAnyPublisher()
        }

        return Just(destinations)
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }
}
