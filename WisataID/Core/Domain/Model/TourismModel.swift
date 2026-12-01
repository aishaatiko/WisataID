//
//  TourismModel.swift
//  WisataID
//
//  Created by ais on 19/11/26.
//

import Foundation

struct TourismModel: Identifiable {
    let id: Int
    let name: String
    let description: String
    let address: String
    let longitude: Double
    let latitude: Double
    let image: String
}
