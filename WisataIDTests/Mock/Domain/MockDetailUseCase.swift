//
//  MockDetailUseCase.swift
//  WisataID
//
//  Created by ais on 24/11/26.
//

import Combine
import WisataIDCore
@testable import WisataID

final class MockDetailUseCase: DetailUseCase {
    var destination: TourismModel?
    var error: Error?
    var receivedDestinationID: Int?

    func getDestination(id: Int) -> AnyPublisher<TourismModel, Error> {
        receivedDestinationID = id

        if let error {
            return Fail(error: error)
                .eraseToAnyPublisher()
        }

        guard let destination else {
            return Fail(error: TestError.missingDestination)
                .eraseToAnyPublisher()
        }

        return Just(destination)
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }

    private enum TestError: Error {
        case missingDestination
    }
}
