//
//  HomePresenterTests.swift
//  WisataID
//
//  Created by ais on 24/11/26.
//

import Combine
import Common
import Home
import WisataIDCore
@testable import WisataID
import XCTest

final class HomePresenterTests: XCTestCase {
    private var homeUseCase: MockHomeUseCase!
    private var searchUseCase: MockSearchUseCase!
    private var sut: HomePresenter!
    private var cancellables = Set<AnyCancellable>()

    override func setUp() {
        super.setUp()
        homeUseCase = MockHomeUseCase()
        searchUseCase = MockSearchUseCase()
        sut = HomePresenter(
            homeUseCase: homeUseCase,
            searchUseCase: searchUseCase
        )
    }

    override func tearDown() {
        cancellables.removeAll()
        sut = nil
        homeUseCase = nil
        searchUseCase = nil
        super.tearDown()
    }

    func testGetDestinationsSuccess() {
        let destination = makeDestination()
        homeUseCase.destinations = [destination]

        let expectation = expectation(description: "Loading finished")

        sut.$loadingState
            .dropFirst()
            .filter { !$0 }
            .sink { _ in
                expectation.fulfill()
            }
            .store(in: &cancellables)

        sut.getDestinations()

        wait(for: [expectation], timeout: 1)

        XCTAssertTrue(homeUseCase.receivedGetDestinations)
        XCTAssertEqual(sut.destinations.count, 1)
        XCTAssertEqual(sut.destinations.first?.id, destination.id)
        XCTAssertFalse(sut.loadingState)
        XCTAssertTrue(sut.errorMessage.isEmpty)
    }

    func testGetDestinationsFailure() {
        homeUseCase.error = TestError.sample

        let expectation = expectation(description: "Loading finished")

        sut.$loadingState
            .dropFirst()
            .filter { !$0 }
            .sink { _ in
                expectation.fulfill()
            }
            .store(in: &cancellables)

        sut.getDestinations()

        wait(for: [expectation], timeout: 1)

        XCTAssertTrue(homeUseCase.receivedGetDestinations)
        XCTAssertFalse(sut.loadingState)
        XCTAssertEqual(sut.errorMessage, TestError.sample.localizedDescription)
    }

    func testSearchDestinationsSuccess() {
        let destination = makeDestination()
        searchUseCase.destinations = [destination]

        let expectation = expectation(description: "Loading finished")

        sut.$loadingState
            .dropFirst()
            .filter { !$0 }
            .sink { _ in
                expectation.fulfill()
            }
            .store(in: &cancellables)

        sut.searchDestinations(query: "Borobudur")

        wait(for: [expectation], timeout: 1)

        XCTAssertEqual(searchUseCase.receivedSearchQuery, "Borobudur")
        XCTAssertEqual(sut.searchResults.count, 1)
        XCTAssertEqual(sut.searchResults.first?.id, destination.id)
        XCTAssertFalse(sut.loadingState)
        XCTAssertTrue(sut.errorMessage.isEmpty)
    }

    func testSearchDestinationsFailure() {
        searchUseCase.error = TestError.sample

        let expectation = expectation(description: "Loading finished")

        sut.$loadingState
            .dropFirst()
            .filter { !$0 }
            .sink { _ in
                expectation.fulfill()
            }
            .store(in: &cancellables)

        sut.searchDestinations(query: "Borobudur")

        wait(for: [expectation], timeout: 1)

        XCTAssertEqual(searchUseCase.receivedSearchQuery, "Borobudur")
        XCTAssertFalse(sut.loadingState)
        XCTAssertEqual(sut.errorMessage, TestError.sample.localizedDescription)
    }

    func testSearchDestinationsWithEmptyQuery() {
        let destination = makeDestination()
        homeUseCase.destinations = [destination]

        let expectation = expectation(description: "Loading finished")

        sut.$loadingState
            .dropFirst()
            .filter { !$0 }
            .sink { _ in
                expectation.fulfill()
            }
            .store(in: &cancellables)

        sut.searchDestinations(query: "   ")

        wait(for: [expectation], timeout: 1)

        XCTAssertTrue(homeUseCase.receivedGetDestinations)
        XCTAssertNil(searchUseCase.receivedSearchQuery)
        XCTAssertEqual(sut.destinations.count, 1)
        XCTAssertFalse(sut.loadingState)
    }

    private func makeDestination() -> TourismModel {
        TourismModel(
            id: 1,
            name: "Candi Borobudur",
            description: "Candi Buddha di Magelang",
            address: "Magelang, Jawa Tengah",
            longitude: 110.2038,
            latitude: -7.6079,
            image: "borobudur.jpg"
        )
    }

    private enum TestError: LocalizedError {
        case sample

        var errorDescription: String? {
            "Something went wrong"
        }
    }
}
