//
//  MockHomeUseCase.swift
//  WisataID
//
//  Created by ais on 24/11/26.
//

import Combine
import WisataIDCore
@testable import WisataID

final class MockHomeUseCase: HomeUseCase {
    var destinations: [TourismModel] = []
    var error: Error?
    var receivedGetDestinations = false

    func getDestinations() -> AnyPublisher<[TourismModel], Error> {
        receivedGetDestinations = true

        if let error {
            return Fail(error: error)
                .eraseToAnyPublisher()
        }

        return Just(destinations)
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }
}
