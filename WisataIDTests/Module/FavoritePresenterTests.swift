//
//  FavoritePresenterTests.swift
//  WisataID
//
//  Created by ais on 24/11/26.
//

import Combine
import Favorite
import WisataIDCore
@testable import WisataID
import XCTest

final class FavoritePresenterTests: XCTestCase {
    private var favoriteUseCase: MockFavoriteUseCase!
    private var sut: FavoritePresenter!
    private var cancellables = Set<AnyCancellable>()

    override func setUp() {
        super.setUp()
        favoriteUseCase = MockFavoriteUseCase()
        sut = FavoritePresenter(favoriteUseCase: favoriteUseCase)
    }

    override func tearDown() {
        cancellables.removeAll()
        sut = nil
        favoriteUseCase = nil
        super.tearDown()
    }

    func testGetFavoritesSuccess() {
        let destination = makeDestination()
        favoriteUseCase.favorites = [destination]

        let expectation = expectation(description: "Loading finished")

        sut.$loadingState
            .dropFirst()
            .filter { !$0 }
            .prefix(1)
            .sink { _ in
                expectation.fulfill()
            }
            .store(in: &cancellables)

        sut.getFavorites()

        wait(for: [expectation], timeout: 1)

        XCTAssertEqual(sut.favorites.count, 1)
        XCTAssertEqual(sut.favorites.first?.id, destination.id)
        XCTAssertEqual(sut.filteredFavorites.count, 1)
        XCTAssertFalse(sut.loadingState)
        XCTAssertTrue(sut.errorMessage.isEmpty)
    }

    func testGetFavoritesFailure() {
        favoriteUseCase.getFavoritesError = TestError.sample

        let expectation = expectation(description: "Loading finished")

        sut.$loadingState
            .dropFirst()
            .filter { !$0 }
            .prefix(1)
            .sink { _ in
                expectation.fulfill()
            }
            .store(in: &cancellables)

        sut.getFavorites()

        wait(for: [expectation], timeout: 1)

        XCTAssertTrue(sut.favorites.isEmpty)
        XCTAssertFalse(sut.loadingState)
        XCTAssertEqual(
            sut.errorMessage,
            TestError.sample.localizedDescription
        )
    }

    func testFilterFavoritesWithEmptySearchText() {
        let destinations = makeDestinations()
        sut.favorites = destinations
        sut.searchText = ""

        XCTAssertEqual(sut.filteredFavorites.count, 3)
    }

    func testFilterFavoritesByName() {
        sut.favorites = makeDestinations()
        sut.searchText = "Borobudur"

        XCTAssertEqual(sut.filteredFavorites.count, 1)
        XCTAssertEqual(sut.filteredFavorites.first?.id, 1)
    }

    func testFilterFavoritesByAddress() {
        sut.favorites = makeDestinations()
        sut.searchText = "Yogyakarta"

        XCTAssertEqual(sut.filteredFavorites.count, 1)
        XCTAssertEqual(sut.filteredFavorites.first?.id, 2)
    }

    func testFilterFavoritesCaseInsensitive() {
        sut.favorites = makeDestinations()
        sut.searchText = "BOROBUDUR"

        XCTAssertEqual(sut.filteredFavorites.count, 1)
        XCTAssertEqual(sut.filteredFavorites.first?.id, 1)
    }

    func testFilterFavoritesWithWhitespaceSearchText() {
        sut.favorites = makeDestinations()
        sut.searchText = "   "

        XCTAssertEqual(sut.filteredFavorites.count, 3)
    }

    func testFilterFavoritesWithNoMatchingResults() {
        sut.favorites = makeDestinations()
        sut.searchText = "Unknown Destination"

        XCTAssertTrue(sut.filteredFavorites.isEmpty)
    }

    func testFilteredFavoritesUpdateWhenFavoritesChange() {
        sut.searchText = "Borobudur"
        sut.favorites = makeDestinations()

        XCTAssertEqual(sut.filteredFavorites.count, 1)
        XCTAssertEqual(sut.filteredFavorites.first?.id, 1)
    }

    func testFilteredFavoritesUpdateWhenSearchTextChanges() {
        sut.favorites = makeDestinations()

        sut.searchText = "Borobudur"

        XCTAssertEqual(sut.filteredFavorites.count, 1)
        XCTAssertEqual(sut.filteredFavorites.first?.id, 1)

        sut.searchText = "Yogyakarta"

        XCTAssertEqual(sut.filteredFavorites.count, 1)
        XCTAssertEqual(sut.filteredFavorites.first?.id, 2)
    }

    private func makeDestinations() -> [TourismModel] {
        [
            TourismModel(
                id: 1,
                name: "Candi Borobudur",
                description: "Candi Buddha di Magelang",
                address: "Magelang, Jawa Tengah",
                longitude: 110.2038,
                latitude: -7.6079,
                image: "borobudur.jpg"
            ),
            TourismModel(
                id: 2,
                name: "Pantai Parangtritis",
                description: "Pantai di Yogyakarta",
                address: "Yogyakarta",
                longitude: 110.3292,
                latitude: -8.0245,
                image: "parangtritis.jpg"
            ),
            TourismModel(
                id: 3,
                name: "Kawah Ijen",
                description: "Kawah vulkanik",
                address: "Banyuwangi, Jawa Timur",
                longitude: 114.2420,
                latitude: -8.0580,
                image: "ijen.jpg"
            )
        ]
    }

    private func makeDestination() -> TourismModel {
        makeDestinations()[0]
    }

    private enum TestError: LocalizedError {
        case sample

        var errorDescription: String? {
            "Something went wrong"
        }
    }
}
