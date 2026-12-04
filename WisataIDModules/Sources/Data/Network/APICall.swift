//
//  APICall.swift
//  WisataID
//
//  Created by ais on 19/11/26.
//

import Foundation

public struct API {
    public static let baseURL = "https://tourism-api.dicoding.dev"
}

public protocol Endpoint {
    var url: String { get }
}

public enum Endpoints {

    public enum Gets: Endpoint {
        case destinations
        case detail(id: Int)
        case search(query: String)

        public var url: String {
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
