//
//  FavoriteInteractorTests.swift
//  WisataID
//
//  Created by ais on 24/11/26.
//

import Combine
import WisataIDCore
@testable import WisataID
import XCTest

final class FavoriteInteractorTests: XCTestCase {

    private var repository: MockFavoriteRepository!
    private var sut: FavoriteInteractor!
    private var cancellables = Set<AnyCancellable>()

    override func setUp() {
        super.setUp()

        repository = MockFavoriteRepository()
        sut = FavoriteInteractor(repository: repository)
    }

    override func tearDown() {
        cancellables.removeAll()
        sut = nil
        repository = nil

        super.tearDown()
    }

    func testGetFavoritesSuccess() {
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

        repository.favorites = expected

        let expectation = expectation(description: "Get favorites")

        sut.getFavorites()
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

    func testGetFavoritesFailure() {
        repository.getFavoritesError = TestError.expectedError

        let expectation = expectation(description: "Get favorites failure")

        sut.getFavorites()
            .sink(
                receiveCompletion: { completion in
                    if case .failure(let error) = completion {
                        XCTAssertTrue(error is TestError)
                        expectation.fulfill()
                    }
                },
                receiveValue: { _ in
                    XCTFail("Expected an error but received favorites")
                }
            )
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 1)
    }

    func testAddFavoriteSuccess() {
        let destination = makeDestination()
        repository.addFavoriteResult = true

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
                    XCTAssertEqual(self.repository.receivedDestination?.id, destination.id)

                    expectation.fulfill()
                }
            )
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 1)
    }

    func testAddFavoriteReturnsFalse() {
        repository.addFavoriteResult = false

        let expectation = expectation(description: "Add favorite returns false")

        sut.addFavorite(makeDestination())
            .sink(
                receiveCompletion: { completion in
                    if case .failure(let error) = completion {
                        XCTFail("Unexpected error: \(error)")
                    }
                },
                receiveValue: { result in
                    XCTAssertFalse(result)
                    expectation.fulfill()
                }
            )
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 1)
    }

    func testAddFavoriteFailure() {
        repository.addFavoriteError = TestError.expectedError

        let expectation = expectation(description: "Add favorite failure")

        sut.addFavorite(makeDestination())
            .sink(
                receiveCompletion: { completion in
                    if case .failure(let error) = completion {
                        XCTAssertTrue(error is TestError)
                        expectation.fulfill()
                    }
                },
                receiveValue: { _ in
                    XCTFail("Expected an error but received a result")
                }
            )
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 1)
    }

    func testRemoveFavoriteSuccess() {
        repository.removeFavoriteResult = true

        let expectation = expectation(description: "Remove favorite")

        sut.removeFavorite(id: 1)
            .sink(
                receiveCompletion: { completion in
                    if case .failure(let error) = completion {
                        XCTFail("Unexpected error: \(error)")
                    }
                },
                receiveValue: { result in
                    XCTAssertTrue(result)
                    XCTAssertEqual(self.repository.receivedRemoveFavoriteID, 1)

                    expectation.fulfill()
                }
            )
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 1)
    }

    func testRemoveFavoriteReturnsFalse() {
        repository.removeFavoriteResult = false

        let expectation = expectation(description: "Remove favorite returns false")

        sut.removeFavorite(id: 1)
            .sink(
                receiveCompletion: { completion in
                    if case .failure(let error) = completion {
                        XCTFail("Unexpected error: \(error)")
                    }
                },
                receiveValue: { result in
                    XCTAssertFalse(result)
                    expectation.fulfill()
                }
            )
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 1)
    }

    func testRemoveFavoriteFailure() {
        repository.removeFavoriteError = TestError.expectedError

        let expectation = expectation(description: "Remove favorite failure")

        sut.removeFavorite(id: 1)
            .sink(
                receiveCompletion: { completion in
                    if case .failure(let error) = completion {
                        XCTAssertTrue(error is TestError)
                        expectation.fulfill()
                    }
                },
                receiveValue: { _ in
                    XCTFail("Expected an error but received a result")
                }
            )
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 1)
    }

    func testIsFavoriteSuccess() {
        repository.isFavoriteResult = true

        let expectation = expectation(description: "Check favorite")

        sut.isFavorite(id: 1)
            .sink(
                receiveCompletion: { completion in
                    if case .failure(let error) = completion {
                        XCTFail("Unexpected error: \(error)")
                    }
                },
                receiveValue: { result in
                    XCTAssertTrue(result)
                    XCTAssertEqual(self.repository.receivedFavoriteID, 1)

                    expectation.fulfill()
                }
            )
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 1)
    }

    func testIsFavoriteReturnsFalse() {
        repository.isFavoriteResult = false

        let expectation = expectation(description: "Check favorite returns false")

        sut.isFavorite(id: 1)
            .sink(
                receiveCompletion: { completion in
                    if case .failure(let error) = completion {
                        XCTFail("Unexpected error: \(error)")
                    }
                },
                receiveValue: { result in
                    XCTAssertFalse(result)
                    expectation.fulfill()
                }
            )
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 1)
    }

    func testIsFavoriteFailure() {
        repository.isFavoriteError = TestError.expectedError

        let expectation = expectation(description: "Check favorite failure")

        sut.isFavorite(id: 1)
            .sink(
                receiveCompletion: { completion in
                    if case .failure(let error) = completion {
                        XCTAssertTrue(error is TestError)
                        expectation.fulfill()
                    }
                },
                receiveValue: { _ in
                    XCTFail("Expected an error but received a result")
                }
            )
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 1)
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
}

private enum TestError: Error {
    case expectedError
}
