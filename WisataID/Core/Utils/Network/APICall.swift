//
//  APICall.swift
//  WisataID
//
//  Created by ais on 19/11/26.
//

import Foundation

struct API {
    static let baseURL = "https://tourism-api.dicoding.dev"
}

protocol Endpoint {
    var url: String { get }
}

enum Endpoints {

    enum Gets: Endpoint {
        case destinations
        case detail(id: Int)
        case search(query: String)

        var url: String {
            switch self {
            case .destinations:
                return "\(API.baseURL)/list"

            case .detail(let id):
                return "\(API.baseURL)/detail/\(id)"

            case .search(let query):
                var components = URLComponents(
                    string: "\(API.baseURL)/search"
                )
                components?.queryItems = [
                    URLQueryItem(name: "q", value: query)
                ]
                return components?.url?.absoluteString ?? ""
            }
        }
    }
}
