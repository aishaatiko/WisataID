//
//  TourismEntity.swift
//  WisataID
//
//  Created by ais on 19/11/26.
//

import Foundation
import SwiftData

@Model
public final class TourismEntity {
    public var id: Int
    public var name: String
    public var descriptionText: String
    public var address: String
    public var longitude: Double
    public var latitude: Double
    public var image: String

    public init(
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
