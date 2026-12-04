//
//  PreviewSearchUseCase.swift
//  WisataID
//
//  Created by ais on 24/11/26.
//

import Combine
import WisataIDCore

struct PreviewSearchUseCase: SearchUseCase {
    func searchDestinations(query: String) -> AnyPublisher<[TourismModel], Error> {
        let destinations = [
            TourismModel(
                id: 100,
                name: "Borobudur Temple",
                description: "A historic Buddhist temple in Central Java.",
                address: "Magelang, Central Java",
                longitude: 110.2038,
                latitude: -7.6079,
                image: "https://cdn.pixabay.com/photo/2016/01/18/04/26/kelimutu-1145980_1280.jpg"
            )
        ]

        let results = destinations

        return Just(results)
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }
}
