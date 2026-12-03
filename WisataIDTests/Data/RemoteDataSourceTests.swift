//
//  RemoteDataSourceTests.swift
//  WisataID
//
//  Created by ais on 24/11/26.
//

import Alamofire
import Combine
import Data
@testable import WisataID
import XCTest

final class RemoteDataSourceTests: XCTestCase {

    private var sut: RemoteDataSource!
    private var session: Session!
    private var cancellables = Set<AnyCancellable>()

    override func setUp() {
        super.setUp()

        let configuration = URLSessionConfiguration.ephemeral
        configuration.protocolClasses = [MockURLProtocol.self]

        session = Session(configuration: configuration)
        sut = RemoteDataSource(session: session)
    }

    override func tearDown() {
        MockURLProtocol.requestHandler = nil
        cancellables.removeAll()
        session = nil
        sut = nil

        super.tearDown()
    }

    func testGetDestinationsSuccess() {
        let expectation = expectation(description: "Get destinations successfully")

        let responseData = Data(
            TourismResponseMock.destinationJSON.utf8
        )

        MockURLProtocol.requestHandler = { request in
            guard let url = request.url else {
                throw URLError(.badURL)
            }

            XCTAssertEqual(
                request.url?.absoluteString,
                Endpoints.Gets.destinations.url
            )

            guard let response = HTTPURLResponse(
                url: url,
                statusCode: 200,
                httpVersion: nil,
                headerFields: nil
            ) else {
                throw URLError(.badServerResponse)
            }

            return (response, responseData)
        }

        sut.getDestinations()
            .sink(
                receiveCompletion: { completion in
                    if case .failure(let error) = completion {
                        XCTFail("Unexpected error: \(error)")
                    }

                    expectation.fulfill()
                },
                receiveValue: { destinations in
                    XCTAssertEqual(destinations.count, 1)
                    XCTAssertEqual(destinations.first?.id, 1)
                    XCTAssertEqual(destinations.first?.name, "Borobudur")
                    XCTAssertEqual(
                        destinations.first?.address,
                        "Magelang, Central Java"
                    )
                }
            )
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 5)
    }

    func testGetDestinationsFailure() {
        let expectation = expectation(description: "Get destinations failure")

        MockURLProtocol.requestHandler = { request in
            guard let url = request.url else {
                throw URLError(.badURL)
            }

            guard let response = HTTPURLResponse(
                url: url,
                statusCode: 500,
                httpVersion: nil,
                headerFields: nil
            ) else {
                throw URLError(.badServerResponse)
            }

            return (response, Data())
        }

        sut.getDestinations()
            .sink(
                receiveCompletion: { completion in
                    if case .failure(let error) = completion {
                        XCTAssertTrue(error is AFError)
                    } else {
                        XCTFail("Expected an API error")
                    }

                    expectation.fulfill()
                },
                receiveValue: { _ in
                    XCTFail("Expected failure, but received destinations")
                }
            )
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 5)
    }

    func testGetDestinationSuccess() {
        let expectation = expectation(description: "Get destination successfully")

        let responseData = Data(
            TourismResponseMock.detailJSON.utf8
        )

        MockURLProtocol.requestHandler = { request in
            guard let url = request.url else {
                throw URLError(.badURL)
            }
            XCTAssertEqual(
                request.url?.absoluteString,
                Endpoints.Gets.detail(id: 1).url
            )

            guard let response = HTTPURLResponse(
                url: url,
                statusCode: 200,
                httpVersion: nil,
                headerFields: nil
            ) else {
                throw URLError(.badServerResponse)
            }

            return (response, responseData)
        }

        sut.getDestination(id: 1)
            .sink(
                receiveCompletion: { completion in
                    if case .failure(let error) = completion {
                        XCTFail("Unexpected error: \(error)")
                    }

                    expectation.fulfill()
                },
                receiveValue: { destination in
                    XCTAssertEqual(destination.id, 1)
                    XCTAssertEqual(destination.name, "Borobudur")
                    XCTAssertEqual(
                        destination.description,
                        "A historical temple"
                    )
                    XCTAssertEqual(
                        destination.address,
                        "Magelang, Central Java"
                    )
                }
            )
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 5)
    }

    func testGetDestinationFailure() {
        let expectation = expectation(description: "Get destination failure")

        MockURLProtocol.requestHandler = { request in
            guard let url = request.url else {
                throw URLError(.badURL)
            }
            guard let response = HTTPURLResponse(
                url: url,
                statusCode: 500,
                httpVersion: nil,
                headerFields: nil
            ) else {
                throw URLError(.badServerResponse)
            }

            return (response, Data())
        }

        sut.getDestination(id: 1)
            .sink(
                receiveCompletion: { completion in
                    if case .failure(let error) = completion {
                        XCTAssertTrue(error is AFError)
                    } else {
                        XCTFail("Expected an API error")
                    }

                    expectation.fulfill()
                },
                receiveValue: { _ in
                    XCTFail("Expected failure, but received a destination")
                }
            )
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 5)
    }

    func testSearchDestinationsSuccess() {
        let expectation = expectation(description: "Search destinations successfully")

        let responseData = Data(
            TourismResponseMock.destinationJSON.utf8
        )

        MockURLProtocol.requestHandler = { request in
            guard let url = request.url else {
                throw URLError(.badURL)
            }
            let components = URLComponents(
                url: url,
                resolvingAgainstBaseURL: false
            )

            XCTAssertEqual(
                components?.path,
                "/search"
            )
            XCTAssertEqual(
                components?.queryItems?.first(where: { $0.name == "q" })?.value,
                "Bali"
            )

            guard let response = HTTPURLResponse(
                url: url,
                statusCode: 200,
                httpVersion: nil,
                headerFields: nil
            ) else {
                throw URLError(.badServerResponse)
            }

            return (response, responseData)
        }

        sut.searchDestinations(query: "Bali")
            .sink(
                receiveCompletion: { completion in
                    if case .failure(let error) = completion {
                        XCTFail("Unexpected error: \(error)")
                    }

                    expectation.fulfill()
                },
                receiveValue: { destinations in
                    XCTAssertEqual(destinations.count, 1)
                    XCTAssertEqual(destinations.first?.id, 1)
                    XCTAssertEqual(destinations.first?.name, "Borobudur")
                }
            )
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 5)
    }

    func testSearchDestinationsFailure() {
        let expectation = expectation(description: "Search destinations failure")

        MockURLProtocol.requestHandler = { request in
            guard let url = request.url else {
                throw URLError(.badURL)
            }

            guard let response = HTTPURLResponse(
                url: url,
                statusCode: 500,
                httpVersion: nil,
                headerFields: nil
            ) else {
                throw URLError(.badServerResponse)
            }

            return (response, Data())
        }

        sut.searchDestinations(query: "Bali")
            .sink(
                receiveCompletion: { completion in
                    if case .failure(let error) = completion {
                        XCTAssertTrue(error is AFError)
                    } else {
                        XCTFail("Expected an API error")
                    }

                    expectation.fulfill()
                },
                receiveValue: { _ in
                    XCTFail("Expected failure, but received destinations")
                }
            )
            .store(in: &cancellables)

        wait(for: [expectation], timeout: 5)
    }
}
