//
//  DetailInteractorTests.swift
//  WisataID
//
//  Created by ais on 24/11/26.
//

import Combine
import WisataIDCore
@testable import WisataID
import XCTest

final class DetailInteractorTests: XCTestCase {

    private var repository: MockTourismRepository!
    private var sut: DetailInteractor!
    private var cancellables = Set<AnyCancellable>()

    override func setUp() {
        super.setUp()

        repository = MockTourismRepository()
        sut = DetailInteractor(repository: repository)
    }

    override func tearDown() {
        cancellables.removeAll()
        sut = nil
        repository = nil

        super.tearDown()
    }

    func testGetDestinationSuccess() {
        let expected = TourismModel(
            id: 1,
            name: "Candi Borobudur",
            description: "Candi Buddha di Magelang",
            address: "Magelang, Jawa Tengah",
            longitude: 110.2038,
            latitude: -7.6079,
            image: "borobudur.jpg"
        )

        repository.destination = expected

        let expectation = expectation(description: "Get destination")

        sut.getDestination(id: 1)
            .sink(
                receiveCompletion: { completion in
                    if case .failure(let error) = completion {
                        XCTFail("Unexpected error: \(error)")
                    }
                },
                receiveValue: { result in
                    XCTAssertEqual(result.id, expected.id)
                    XCTAssertEqual(result.name, expected.name)

                    expectation.fulfill()
                }
            )
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 1)
    }

    func testGetDestinationFailure() {
        repository.destinationError = TestError.expectedError

        let expectation = expectation(description: "Get destination failure")

        sut.getDestination(id: 1)
            .sink(
                receiveCompletion: { completion in
                    if case .failure(let error) = completion {
                        XCTAssertTrue(error is TestError)
                        expectation.fulfill()
                    }
                },
                receiveValue: { _ in
                    XCTFail("Expected an error but received a destination")
                }
            )
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 1)
    }
}

private enum TestError: Error {
    case expectedError
}
