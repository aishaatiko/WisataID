//
//  DetailPresenterTests.swift
//  WisataID
//
//  Created by ais on 24/11/26.
//

import Combine
@testable import WisataID
import XCTest

final class DetailPresenterTests: XCTestCase {
    private var detailUseCase: MockDetailUseCase!
    private var favoriteUseCase: MockFavoriteUseCase!
    private var sut: DetailPresenter!
    private var cancellables = Set<AnyCancellable>()

    override func setUp() {
        super.setUp()
        detailUseCase = MockDetailUseCase()
        favoriteUseCase = MockFavoriteUseCase()
        sut = DetailPresenter(
            detailUseCase: detailUseCase,
            favoriteUseCase: favoriteUseCase
        )
    }

    override func tearDown() {
        cancellables.removeAll()
        sut = nil
        detailUseCase = nil
        favoriteUseCase = nil
        super.tearDown()
    }

    func testGetDestinationSuccess() {
        let destination = makeDestination()
        detailUseCase.destination = destination
        favoriteUseCase.isFavoriteResult = true

        sut.getDestination(id: destination.id)

        waitForFavoriteStatus()

        XCTAssertEqual(detailUseCase.receivedDestinationID, destination.id)
        XCTAssertEqual(sut.destination?.id, destination.id)
        XCTAssertTrue(sut.isFavorite)
        XCTAssertFalse(sut.loadingState)
        XCTAssertTrue(sut.errorMessage.isEmpty)
        XCTAssertTrue(sut.favoriteErrorMessage.isEmpty)
    }

    func testGetDestinationFailure() {
        detailUseCase.error = TestError.sample

        sut.getDestination(id: 1)

        waitForLoadingToFinish()

        XCTAssertEqual(detailUseCase.receivedDestinationID, 1)
        XCTAssertFalse(sut.loadingState)
        XCTAssertEqual(
            sut.errorMessage,
            TestError.sample.localizedDescription
        )
        XCTAssertNil(sut.destination)
    }

    func testCheckFavoriteStatusSuccess() {
        favoriteUseCase.isFavoriteResult = true

        sut.checkFavoriteStatus(id: 1)

        let expectation = expectation(description: "Favorite status updated")

        sut.$isFavorite
            .dropFirst()
            .filter { $0 }
            .sink { _ in
                expectation.fulfill()
            }
            .store(in: &cancellables)

        // Allow the scheduled Combine delivery to complete.
        wait(for: [expectation], timeout: 1)

        XCTAssertEqual(favoriteUseCase.receivedFavoriteID, 1)
        XCTAssertTrue(sut.isFavorite)
        XCTAssertTrue(sut.favoriteErrorMessage.isEmpty)
    }

    func testCheckFavoriteStatusFailure() {
        favoriteUseCase.isFavoriteError = TestError.sample

        sut.checkFavoriteStatus(id: 1)

        let expectation = expectation(description: "Favorite status error")

        sut.$favoriteErrorMessage
            .dropFirst()
            .filter { !$0.isEmpty }
            .sink { _ in
                expectation.fulfill()
            }
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 1)

        XCTAssertEqual(
            sut.favoriteErrorMessage,
            TestError.sample.localizedDescription
        )
    }

    func testToggleFavoriteAddSuccess() {
        let destination = makeDestination()
        sut.destination = destination

        sut.toggleFavorite()
        waitForFavoriteLoadingToFinish()

        XCTAssertEqual(
            favoriteUseCase.receivedAddedDestination?.id,
            destination.id
        )
        XCTAssertTrue(sut.isFavorite)
        XCTAssertTrue(sut.showFavoriteAlert)
        XCTAssertEqual(
            sut.favoriteAlertMessage,
            "Berhasil ditambahkan ke Favorit."
        )
        XCTAssertTrue(sut.favoriteErrorMessage.isEmpty)
    }

    func testToggleFavoriteAddFailure() {
        let destination = makeDestination()
        sut.destination = destination
        favoriteUseCase.addFavoriteError = TestError.sample

        sut.toggleFavorite()
        waitForFavoriteLoadingToFinish()

        XCTAssertEqual(
            favoriteUseCase.receivedAddedDestination?.id,
            destination.id
        )
        XCTAssertFalse(sut.isFavorite)
        XCTAssertFalse(sut.showFavoriteAlert)
        XCTAssertEqual(
            sut.favoriteErrorMessage,
            TestError.sample.localizedDescription
        )
    }

    func testToggleFavoriteAddUnsuccessful() {
        sut.destination = makeDestination()
        favoriteUseCase.addFavoriteResult = false

        sut.toggleFavorite()
        waitForFavoriteLoadingToFinish()

        XCTAssertFalse(sut.isFavorite)
        XCTAssertFalse(sut.showFavoriteAlert)
    }

    func testToggleFavoriteRemoveSuccess() {
        let destination = makeDestination()
        sut.destination = destination
        sut.isFavorite = true

        sut.toggleFavorite()
        waitForFavoriteLoadingToFinish()

        XCTAssertEqual(
            favoriteUseCase.receivedRemovedFavoriteID,
            destination.id
        )
        XCTAssertFalse(sut.isFavorite)
        XCTAssertFalse(sut.showFavoriteAlert)
        XCTAssertTrue(sut.favoriteErrorMessage.isEmpty)
    }

    func testToggleFavoriteRemoveFailure() {
        let destination = makeDestination()
        sut.destination = destination
        sut.isFavorite = true
        favoriteUseCase.removeFavoriteError = TestError.sample

        sut.toggleFavorite()
        waitForFavoriteLoadingToFinish()

        XCTAssertEqual(
            favoriteUseCase.receivedRemovedFavoriteID,
            destination.id
        )
        XCTAssertTrue(sut.isFavorite)
        XCTAssertEqual(
            sut.favoriteErrorMessage,
            TestError.sample.localizedDescription
        )
    }

    func testToggleFavoriteRemoveUnsuccessful() {
        sut.destination = makeDestination()
        sut.isFavorite = true
        favoriteUseCase.removeFavoriteResult = false

        sut.toggleFavorite()
        waitForFavoriteLoadingToFinish()

        XCTAssertTrue(sut.isFavorite)
        XCTAssertFalse(sut.showFavoriteAlert)
    }

    func testToggleFavoriteWithoutDestination() {
        sut.toggleFavorite()

        XCTAssertFalse(sut.favoriteLoadingState)
        XCTAssertNil(favoriteUseCase.receivedAddedDestination)
        XCTAssertNil(favoriteUseCase.receivedRemovedFavoriteID)
    }

    func testToggleFavoriteWhileLoading() {
        sut.destination = makeDestination()
        sut.favoriteLoadingState = true

        sut.toggleFavorite()

        XCTAssertTrue(sut.favoriteLoadingState)
        XCTAssertNil(favoriteUseCase.receivedAddedDestination)
        XCTAssertNil(favoriteUseCase.receivedRemovedFavoriteID)
    }

    private func waitForLoadingToFinish() {
        let expectation = expectation(description: "Loading finished")

        sut.$loadingState
            .dropFirst()
            .filter { !$0 }
            .prefix(1)
            .sink { _ in
                expectation.fulfill()
            }
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 1)
    }

    private func waitForFavoriteLoadingToFinish() {
        let expectation = expectation(description: "Favorite loading finished")

        sut.$favoriteLoadingState
            .dropFirst()
            .filter { !$0 }
            .prefix(1)
            .sink { _ in
                expectation.fulfill()
            }
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 1)
    }

    private func waitForFavoriteStatus() {
        let expectation = expectation(description: "Favorite status updated")

        sut.$isFavorite
            .dropFirst()
            .filter { $0 }
            .prefix(1)
            .sink { _ in
                expectation.fulfill()
            }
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

    private enum TestError: LocalizedError {
        case sample

        var errorDescription: String? {
            "Something went wrong"
        }
    }
}
