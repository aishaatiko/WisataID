//
//  FavoriteRepositoryImplTests.swift
//  WisataID
//
//  Created by ais on 24/11/26.
//

import Combine
import Data
import WisataIDCore
@testable import WisataID
import XCTest

final class FavoriteRepositoryImplTests: XCTestCase {
    private var localDataSource: MockLocalDataSource!
    private var sut: FavoriteRepositoryImpl!
    private var cancellables = Set<AnyCancellable>()

    override func setUp() {
        super.setUp()
        localDataSource = MockLocalDataSource()
        sut = FavoriteRepositoryImpl(localDataSource: localDataSource)
    }

    override func tearDown() {
        cancellables.removeAll()
        sut = nil
        localDataSource = nil
        super.tearDown()
    }

    func testGetFavoritesSuccess() {
        localDataSource.favorites = [makeEntity()]

        let expectation = expectation(description: "Get favorites")

        sut.getFavorites()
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
                    XCTAssertEqual(result.first?.description, "A historic Buddhist temple.")
                    expectation.fulfill()
                }
            )
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 1)
    }

    func testGetFavoritesFailure() {
        localDataSource.getFavoritesError = TestError.expectedError

        let expectation = expectation(description: "Get favorites failure")

        sut.getFavorites()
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

    func testAddFavoriteSuccess() {
        let destination = makeDestination()
        let expectation = expectation(description: "Add favorite")

        sut.addFavorite(destination)
            .sink(
                receiveCompletion: { completion in
                    if case .failure(let error) = completion {
                        XCTFail("Unexpected error: \(error)")
                    }
                },
                receiveValue: { result in
                    XCTAssertTrue(result)
                    XCTAssertEqual(self.localDataSource.receivedDestination?.id, destination.id)
                    XCTAssertEqual(self.localDataSource.receivedDestination?.name, destination.name)
                    expectation.fulfill()
                }
            )
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 1)
    }

    func testAddFavoriteFailure() {
        localDataSource.saveFavoriteError = TestError.expectedError

        let expectation = expectation(description: "Add favorite failure")

        sut.addFavorite(makeDestination())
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

    private func makeEntity() -> TourismEntity {
        TourismEntity(
            id: 1,
            name: "Borobudur Temple",
            descriptionText: "A historic Buddhist temple.",
            address: "Magelang, Central Java",
            longitude: 110.2038,
            latitude: -7.6079,
            image: "borobudur.jpg"
        )
    }

    private func makeDestination() -> TourismModel {
        TourismModel(
            id: 1,
            name: "Borobudur Temple",
            description: "A historic Buddhist temple.",
            address: "Magelang, Central Java",
            longitude: 110.2038,
            latitude: -7.6079,
            image: "borobudur.jpg"
        )
    }

    func testRemoveFavoriteSuccess() {
        let destinationID = 1
        let expectation = expectation(description: "Remove favorite")

        sut.removeFavorite(id: destinationID)
            .sink(
                receiveCompletion: { completion in
                    if case .failure(let error) = completion {
                        XCTFail("Unexpected error: \(error)")
                    }
                },
                receiveValue: { result in
                    XCTAssertTrue(result)
                    XCTAssertEqual(self.localDataSource.receivedRemoveFavoriteID, destinationID)
                    expectation.fulfill()
                }
            )
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 1)
    }

    func testRemoveFavoriteFailure() {
        localDataSource.removeFavoriteError = TestError.expectedError

        let expectation = expectation(description: "Remove favorite failure")

        sut.removeFavorite(id: 1)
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

    func testIsFavoriteSuccess() {
        let destinationID = 1
        let expectation = expectation(description: "Check favorite")

        sut.isFavorite(id: destinationID)
            .sink(
                receiveCompletion: { completion in
                    if case .failure(let error) = completion {
                        XCTFail("Unexpected error: \(error)")
                    }
                },
                receiveValue: { result in
                    XCTAssertTrue(result)
                    XCTAssertEqual(self.localDataSource.receivedFavoriteID, destinationID)
                    expectation.fulfill()
                }
            )
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 1)
    }

    func testIsFavoriteFailure() {
        localDataSource.isFavoriteError = TestError.expectedError

        let expectation = expectation(description: "Check favorite failure")

        sut.isFavorite(id: 1)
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
