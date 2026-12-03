//
//  HomeInteractorTests.swift
//  WisataID
//
//  Created by ais on 24/11/26.
//

import Combine
import WisataIDCore
@testable import WisataID
import XCTest

final class HomeInteractorTests: XCTestCase {

    private var repository: MockTourismRepository!
    private var sut: HomeInteractor!
    private var cancellables = Set<AnyCancellable>()

    override func setUp() {
        super.setUp()

        repository = MockTourismRepository()
        sut = HomeInteractor(repository: repository)
    }

    override func tearDown() {
        cancellables.removeAll()
        sut = nil
        repository = nil

        super.tearDown()
    }

    func testGetDestinationsSuccess() {
        let expected = [
            TourismModel(
                id: 1,
                name: "Candi Borobudur",
                description: "Candi Buddha di Magelang",
                address: "Magelang, Jawa Tengah",
                longitude: 110.2038,
                latitude: -7.6079,
                image: "borobudur.jpg"
            )
        ]

        repository.destinations = expected

        let expectation = expectation(description: "Get destinations")

        sut.getDestinations()
            .sink(
                receiveCompletion: { completion in
                    if case .failure(let error) = completion {
                        XCTFail("Unexpected error: \(error)")
                    }
                },
                receiveValue: { result in
                    XCTAssertEqual(result.count, expected.count)
                    XCTAssertEqual(result.first?.id, expected.first?.id)
                    XCTAssertEqual(result.first?.name, expected.first?.name)

                    expectation.fulfill()
                }
            )
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 1)
    }

    func testGetDestinationsFailure() {
        repository.error = TestError.expectedError

        let expectation = expectation(description: "Get destinations failure")

        sut.getDestinations()
            .sink(
                receiveCompletion: { completion in
                    if case .failure(let error) = completion {
                        XCTAssertTrue(error is TestError)
                        expectation.fulfill()
                    }
                },
                receiveValue: { _ in
                    XCTFail("Expected an error but received destinations")
                }
            )
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 1)
    }
}

private enum TestError: Error {
    case expectedError
}
