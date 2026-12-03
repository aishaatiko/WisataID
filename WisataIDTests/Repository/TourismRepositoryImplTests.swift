//
//  TourismRepositoryImplTests.swift
//  WisataID
//
//  Created by ais on 24/11/26.
//

import Combine
import Data
import WisataIDCore
@testable import WisataID
import XCTest

final class TourismRepositoryImplTests: XCTestCase {
    private var remoteDataSource: MockRemoteDataSource!
    private var sut: TourismRepositoryImpl!
    private var cancellables = Set<AnyCancellable>()

    override func setUp() {
        super.setUp()
        remoteDataSource = MockRemoteDataSource()
        sut = TourismRepositoryImpl(remoteDataSource: remoteDataSource)
    }

    override func tearDown() {
        cancellables.removeAll()
        sut = nil
        remoteDataSource = nil
        super.tearDown()
    }

    func testGetDestinationsSuccess() {
        let response = makeResponse()
        remoteDataSource.destinations = [response]

        let expectation = expectation(description: "Get destinations")

        sut.getDestinations()
            .sink(
                receiveCompletion: { completion in
                    if case .failure(let error) = completion {
                        XCTFail("Unexpected error: \(error)")
                    }
                },
                receiveValue: { result in
                    XCTAssertEqual(result.count, 1)
                    XCTAssertEqual(result.first?.id, 1)
                    XCTAssertEqual(result.first?.name, "Borobudur Temple")
                    expectation.fulfill()
                }
            )
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 1)
    }

    func testGetDestinationsFailure() {
        remoteDataSource.destinationsError = TestError.expectedError

        let expectation = expectation(description: "Get destinations failure")

        sut.getDestinations()
            .sink(
                receiveCompletion: { completion in
                    if case .failure = completion {
                        expectation.fulfill()
                    }
                },
                receiveValue: { _ in
                    XCTFail("Expected failure")
                }
            )
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 1)
    }

    func testGetDestinationSuccess() {
        remoteDataSource.destination = makeResponse()

        let expectation = expectation(description: "Get destination")
        let destinationID = 1

        sut.getDestination(id: destinationID)
            .sink(
                receiveCompletion: { completion in
                    if case .failure(let error) = completion {
                        XCTFail("Unexpected error: \(error)")
                    }
                },
                receiveValue: { result in
                    XCTAssertEqual(result.id, destinationID)
                    XCTAssertEqual(result.name, "Borobudur Temple")
                    XCTAssertEqual(self.remoteDataSource.receivedDestinationID, destinationID)
                    expectation.fulfill()
                }
            )
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 1)
    }

    func testGetDestinationFailure() {
        remoteDataSource.destinationError = TestError.expectedError

        let expectation = expectation(description: "Get destination failure")

        sut.getDestination(id: 1)
            .sink(
                receiveCompletion: { completion in
                    if case .failure = completion {
                        expectation.fulfill()
                    }
                },
                receiveValue: { _ in
                    XCTFail("Expected failure")
                }
            )
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 1)
    }

    private func makeResponse() -> TourismResponse {
        TourismResponse(
            id: 1,
            name: "Borobudur Temple",
            description: "A historic Buddhist temple.",
            address: "Magelang, Central Java",
            longitude: 110.2038,
            latitude: -7.6079,
            image: "borobudur.jpg"
        )
    }

    func testGetDestinationFailureWhenIDIsMissing() {
        let response = TourismResponse(
            id: nil,
            name: "Borobudur Temple",
            description: "A historic Buddhist temple.",
            address: "Magelang, Central Java",
            longitude: 110.2038,
            latitude: -7.6079,
            image: "borobudur.jpg"
        )

        assertInvalidDestination(response)
    }

    func testGetDestinationFailureWhenNameIsMissing() {
        let response = TourismResponse(
            id: 1,
            name: nil,
            description: "A historic Buddhist temple.",
            address: "Magelang, Central Java",
            longitude: 110.2038,
            latitude: -7.6079,
            image: "borobudur.jpg"
        )

        assertInvalidDestination(response)
    }

    func testGetDestinationFailureWhenDescriptionIsMissing() {
        let response = TourismResponse(
            id: 1,
            name: "Borobudur Temple",
            description: nil,
            address: "Magelang, Central Java",
            longitude: 110.2038,
            latitude: -7.6079,
            image: "borobudur.jpg"
        )

        assertInvalidDestination(response)
    }

    func testGetDestinationFailureWhenAddressIsMissing() {
        let response = TourismResponse(
            id: 1,
            name: "Borobudur Temple",
            description: "A historic Buddhist temple.",
            address: nil,
            longitude: 110.2038,
            latitude: -7.6079,
            image: "borobudur.jpg"
        )

        assertInvalidDestination(response)
    }

    func testGetDestinationFailureWhenLongitudeIsMissing() {
        let response = TourismResponse(
            id: 1,
            name: "Borobudur Temple",
            description: "A historic Buddhist temple.",
            address: "Magelang, Central Java",
            longitude: nil,
            latitude: -7.6079,
            image: "borobudur.jpg"
        )

        assertInvalidDestination(response)
    }

    func testGetDestinationFailureWhenLatitudeIsMissing() {
        let response = TourismResponse(
            id: 1,
            name: "Borobudur Temple",
            description: "A historic Buddhist temple.",
            address: "Magelang, Central Java",
            longitude: 110.2038,
            latitude: nil,
            image: "borobudur.jpg"
        )

        assertInvalidDestination(response)
    }

    func testGetDestinationFailureWhenImageIsMissing() {
        let response = TourismResponse(
            id: 1,
            name: "Borobudur Temple",
            description: "A historic Buddhist temple.",
            address: "Magelang, Central Java",
            longitude: 110.2038,
            latitude: -7.6079,
            image: nil
        )

        assertInvalidDestination(response)
    }

    private func assertInvalidDestination(_ response: TourismResponse) {
        remoteDataSource.destination = response

        let expectation = expectation(description: "Invalid destination")

        sut.getDestination(id: 1)
            .sink(
                receiveCompletion: { completion in
                    guard case .failure(let error) = completion else {
                        XCTFail("Expected failure")
                        return
                    }

                    let urlError = error as? URLError
                    XCTAssertEqual(urlError?.code, .cannotParseResponse)
                    expectation.fulfill()
                },
                receiveValue: { _ in
                    XCTFail("Expected no destination")
                }
            )
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 1)
    }

    func testSearchDestinationsSuccess() {
        remoteDataSource.searchResults = [makeResponse()]

        let expectation = expectation(description: "Search destinations")
        let query = "Borobudur"

        sut.searchDestinations(query: query)
            .sink(
                receiveCompletion: { completion in
                    if case .failure(let error) = completion {
                        XCTFail("Unexpected error: \(error)")
                    }
                },
                receiveValue: { result in
                    XCTAssertEqual(result.count, 1)
                    XCTAssertEqual(result.first?.id, 1)
                    XCTAssertEqual(result.first?.name, "Borobudur Temple")
                    XCTAssertEqual(self.remoteDataSource.receivedSearchQuery, query)
                    expectation.fulfill()
                }
            )
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 1)
    }

    func testSearchDestinationsFailure() {
        remoteDataSource.searchError = TestError.expectedError

        let expectation = expectation(description: "Search destinations failure")

        sut.searchDestinations(query: "Borobudur")
            .sink(
                receiveCompletion: { completion in
                    if case .failure = completion {
                        expectation.fulfill()
                    }
                },
                receiveValue: { _ in
                    XCTFail("Expected failure")
                }
            )
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 1)
    }
}

private enum TestError: Error {
    case expectedError
}
