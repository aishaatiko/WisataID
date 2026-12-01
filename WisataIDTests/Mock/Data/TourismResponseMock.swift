//
//  TourismResponseMock.swift
//  WisataID
//
//  Created by ais on 24/11/26.
//

import Foundation

enum TourismResponseMock {

    static let destinationJSON = """
    {
        "error": false,
        "message": "success",
        "count": 1,
        "places": [
            {
                "id": 1,
                "name": "Borobudur",
                "description": "A historical temple",
                "address": "Magelang, Central Java",
                "longitude": 110.2038,
                "latitude": -7.6079,
                "image": "https://example.com/borobudur.jpg"
            }
        ]
    }
    """

    static let detailJSON = """
    {
        "error": false,
        "message": "success",
        "place": {
            "id": 1,
            "name": "Borobudur",
            "description": "A historical temple",
            "address": "Magelang, Central Java",
            "longitude": 110.2038,
            "latitude": -7.6079,
            "image": "https://example.com/borobudur.jpg"
        }
    }
    """
}
