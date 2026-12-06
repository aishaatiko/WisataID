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
        let endpoint = Endpoint(path: "/list")

        XCTAssertEqual(
            endpoint.url,
            "\(API.baseURL)/list"
        )
    }

    func testDetailEndpoint() {
        let endpoint = Endpoint(path: "/detail/1")

        XCTAssertEqual(
            endpoint.url,
            "\(API.baseURL)/detail/1"
        )
    }

    func testSearchEndpoint() {
        let endpoint = Endpoint(
            path: "/search",
            parameters: ["q": "Bali"]
        )

        let components = URLComponents(string: endpoint.url)

        XCTAssertEqual(
            components?.path,
            "/search"
        )

        XCTAssertEqual(
            endpoint.parameters?["q"] as? String,
            "Bali"
        )
    }

    func testSearchEndpointWithSpaces() {
        let endpoint = Endpoint(
            path: "/search",
            parameters: ["q": "Yogyakarta City"]
        )

        XCTAssertEqual(
            endpoint.parameters?["q"] as? String,
            "Yogyakarta City"
        )
    }

    func testSearchEndpointWithSpecialCharacters() {
        let endpoint = Endpoint(
            path: "/search",
            parameters: ["q": "Bali & Lombok"]
        )

        XCTAssertEqual(
            endpoint.parameters?["q"] as? String,
            "Bali & Lombok"
        )
    }
}
