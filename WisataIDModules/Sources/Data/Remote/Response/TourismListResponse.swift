//
//  TourismListResponse.swift
//  WisataID
//
//  Created by ais on 19/11/26.
//

import Foundation

public struct TourismListResponse: Decodable, Sendable {
    let error: Bool
    let message: String
    let count: Int?
    let places: [TourismResponse]
}
