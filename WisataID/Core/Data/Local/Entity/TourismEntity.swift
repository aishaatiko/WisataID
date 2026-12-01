//
//  TourismEntity.swift
//  WisataID
//
//  Created by ais on 19/11/26.
//

import Foundation
import SwiftData

@Model
final class TourismEntity {
    var id: Int
    var name: String
    var descriptionText: String
    var address: String
    var longitude: Double
    var latitude: Double
    var image: String

    init(
        id: Int,
        name: String,
        descriptionText: String,
        address: String,
        longitude: Double,
        latitude: Double,
        image: String
    ) {
        self.id = id
        self.name = name
        self.descriptionText = descriptionText
        self.address = address
        self.longitude = longitude
        self.latitude = latitude
        self.image = image
    }
}
