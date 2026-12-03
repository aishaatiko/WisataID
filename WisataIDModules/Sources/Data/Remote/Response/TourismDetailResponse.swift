//
//  TourismDetailResponse.swift
//  WisataID
//
//  Created by ais on 19/11/26.
//

import Foundation

public struct TourismDetailResponse: Decodable, Sendable {
    let error: Bool
    let message: String
    let place: TourismResponse
}
