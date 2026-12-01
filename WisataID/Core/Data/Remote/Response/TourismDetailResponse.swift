//
//  TourismDetailResponse.swift
//  WisataID
//
//  Created by ais on 19/11/26.
//

import Foundation

struct TourismDetailResponse: Decodable {
    let error: Bool
    let message: String
    let place: TourismResponse
}
