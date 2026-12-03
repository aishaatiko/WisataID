//
//  TourismResponse.swift
//  WisataID
//
//  Created by ais on 19/11/26.
//

import Foundation

public struct TourismResponse: Decodable, Sendable {
    public let id: Int?
    public let name: String?
    public let description: String?
    public let address: String?
    public let longitude: Double?
    public let latitude: Double?
    public let image: String?

    public init(
        id: Int? = nil,
        name: String? = nil,
        description: String? = nil,
        address: String? = nil,
        longitude: Double? = nil,
        latitude: Double? = nil,
        image: String? = nil
    ) {
        self.id = id
        self.name = name
        self.description = description
        self.address = address
        self.longitude = longitude
        self.latitude = latitude
        self.image = image
    }
}
