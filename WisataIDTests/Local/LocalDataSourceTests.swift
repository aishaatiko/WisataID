//
//  LocalDataSourceTests.swift
//  WisataID
//
//  Created by ais on 24/11/26.
//

import Combine
import Data
import SwiftData
@testable import WisataID
import XCTest

final class LocalDataSourceTests: XCTestCase {
    private var container: ModelContainer!
    private var context: ModelContext!
    private var sut: LocalDataSource!
    private var cancellables = Set<AnyCancellable>()

    override func setUpWithError() throws {
        super.setUp()

        let configuration = ModelConfiguration(isStoredInMemoryOnly: true)
        container = try ModelContainer(
            for: TourismEntity.self,
            configurations: configuration
        )

        context = ModelContext(container)
        sut = LocalDataSource(context: context)
    }

    override func tearDown() {
        cancellables.removeAll()
        sut = nil
        context = nil
        container = nil
        super.tearDown()
    }

    func testGetFavoritesSuccess() {
        context.insert(makeEntity())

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
                    expectation.fulfill()
                }
            )
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 1)
    }

    func testGetFavoritesWhenEmpty() {
        let expectation = expectation(description: "Get empty favorites")

        sut.getFavorites()
            .sink(
                receiveCompletion: { completion in
                    if case .failure(let error) = completion {
                        XCTFail("Unexpected error: \(error)")
                    }
                },
                receiveValue: { result in
                    XCTAssertTrue(result.isEmpty)
                    expectation.fulfill()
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

    func testSaveFavoriteSuccess() {
        let destination = makeEntity()
        let expectation = expectation(description: "Save favorite")

        sut.saveFavorite(destination)
            .sink(
                receiveCompletion: { completion in
                    if case .failure(let error) = completion {
                        XCTFail("Unexpected error: \(error)")
                    }
                },
                receiveValue: { result in
                    XCTAssertTrue(result)

                    let favorites = try? self.context.fetch(
                        FetchDescriptor<TourismEntity>()
                    )

                    XCTAssertEqual(favorites?.count, 1)
                    XCTAssertEqual(favorites?.first?.id, destination.id)

                    expectation.fulfill()
                }
            )
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 1)
    }

    func testSaveFavoriteWhenAlreadyExists() {
        let existing = makeEntity()
        context.insert(existing)

        let duplicate = makeEntity()
        let expectation = expectation(description: "Save duplicate favorite")

        sut.saveFavorite(duplicate)
            .sink(
                receiveCompletion: { completion in
                    if case .failure(let error) = completion {
                        XCTFail("Unexpected error: \(error)")
                    }
                },
                receiveValue: { result in
                    XCTAssertTrue(result)

                    let favorites = try? self.context.fetch(
                        FetchDescriptor<TourismEntity>()
                    )

                    XCTAssertEqual(favorites?.count, 1)

                    expectation.fulfill()
                }
            )
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 1)
    }

    func testRemoveFavoriteSuccess() {
        context.insert(makeEntity())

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

                    let favorites = try? self.context.fetch(
                        FetchDescriptor<TourismEntity>()
                    )

                    XCTAssertTrue(favorites?.isEmpty ?? false)
                    expectation.fulfill()
                }
            )
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 1)
    }

    func testRemoveFavoriteWhenNotFound() {
        let expectation = expectation(description: "Remove nonexistent favorite")

        sut.removeFavorite(id: 999)
            .sink(
                receiveCompletion: { completion in
                    if case .failure(let error) = completion {
                        XCTFail("Unexpected error: \(error)")
                    }
                },
                receiveValue: { result in
                    XCTAssertTrue(result)

                    let favorites = try? self.context.fetch(
                        FetchDescriptor<TourismEntity>()
                    )

                    XCTAssertTrue(favorites?.isEmpty ?? false)
                    expectation.fulfill()
                }
            )
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 1)
    }

    func testIsFavoriteWhenExists() {
        context.insert(makeEntity())

        let expectation = expectation(description: "Check existing favorite")

        sut.isFavorite(id: 1)
            .sink(
                receiveCompletion: { completion in
                    if case .failure(let error) = completion {
                        XCTFail("Unexpected error: \(error)")
                    }
                },
                receiveValue: { result in
                    XCTAssertTrue(result)
                    expectation.fulfill()
                }
            )
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 1)
    }

    func testIsFavoriteWhenNotExists() {
        let expectation = expectation(description: "Check nonexistent favorite")

        sut.isFavorite(id: 999)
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
}
