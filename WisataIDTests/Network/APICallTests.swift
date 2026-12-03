//
//  APICallTests.swift
//  WisataID
//
//  Created by ais on 24/11/26.
//

import Data
@testable import WisataID
import XCTest

final class APICallTests: XCTestCase {

    func testBaseURL() {
        XCTAssertEqual(
            API.baseURL,
            "https://tourism-api.dicoding.dev"
        )
    }

    func testDestinationsEndpoint() {
        let endpoint = Endpoints.Gets.destinations

        XCTAssertEqual(
            endpoint.url,
            "\(API.baseURL)/list"
        )
    }

    func testDetailEndpoint() {
        let endpoint = Endpoints.Gets.detail(id: 1)

        XCTAssertEqual(
            endpoint.url,
            "\(API.baseURL)/detail/1"
        )
    }

    func testSearchEndpoint() {
        let endpoint = Endpoints.Gets.search(query: "Bali")

        XCTAssertEqual(
            endpoint.url,
            "\(API.baseURL)/search?q=Bali"
        )
    }

    func testSearchEndpointWithSpaces() {
        let endpoint = Endpoints.Gets.search(query: "Yogyakarta City")

        let components = URLComponents(string: endpoint.url)

        XCTAssertEqual(
            components?.queryItems?.first?.value,
            "Yogyakarta City"
        )
    }

    func testSearchEndpointWithSpecialCharacters() {
        let endpoint = Endpoints.Gets.search(query: "Bali & Lombok")

        let components = URLComponents(string: endpoint.url)

        XCTAssertEqual(
            components?.queryItems?.first?.value,
            "Bali & Lombok"
        )
    }
}
