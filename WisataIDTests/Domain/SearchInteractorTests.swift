//
//  SearchInteractorTests.swift
//  WisataID
//
//  Created by ais on 24/11/26.
//

import Combine
import WisataIDCore
@testable import WisataID
import XCTest

final class SearchInteractorTests: XCTestCase {

    private var repository: MockTourismRepository!
    private var sut: SearchInteractor!
    private var cancellables = Set<AnyCancellable>()

    override func setUp() {
        super.setUp()

        repository = MockTourismRepository()
        sut = SearchInteractor(repository: repository)
    }

    override func tearDown() {
        cancellables.removeAll()
        sut = nil
        repository = nil

        super.tearDown()
    }

    func testSearchDestinationsSuccess() {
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

        repository.searchResults = expected

        let query = "Borobudur"
        let expectation = expectation(description: "Search destinations")

        sut.searchDestinations(query: query)
            .sink(
                receiveCompletion: { completion in
                    if case .failure(let error) = completion {
                        XCTFail("Unexpected error: \(error)")
                    }
                },
                receiveValue: { result in
                    XCTAssertEqual(result.count, expected.count)
                    XCTAssertEqual(result.first?.id, expected.first?.id)
                    XCTAssertEqual(self.repository.receivedSearchQuery, query)

                    expectation.fulfill()
                }
            )
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 1)
    }

    func testSearchDestinationsFailure() {
        repository.searchError = TestError.expectedError

        let expectation = expectation(description: "Search destinations failure")

        sut.searchDestinations(query: "Borobudur")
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
