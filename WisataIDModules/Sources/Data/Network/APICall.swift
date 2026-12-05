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
    let path: String
    let parameters: Parameters?

    public init(
        path: String,
        parameters: Parameters? = nil
    ) {
        self.path = path
        self.parameters = parameters
    }

    var url: String {
        API.baseURL + path
    }
}
