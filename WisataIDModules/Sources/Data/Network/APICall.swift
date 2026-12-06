//
//  APICall.swift
//  WisataID
//
//  Created by ais on 19/11/26.
//

import Alamofire
import Foundation

public struct API {
    public static let baseURL = "https://tourism-api.dicoding.dev"
}

public struct Endpoint {
    public let path: String
    public let parameters: Parameters?

    public init(
        path: String,
        parameters: Parameters? = nil
    ) {
        self.path = path
        self.parameters = parameters
    }

    public var url: String {
        API.baseURL + path
    }
}
