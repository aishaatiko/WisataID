//
//  PreviewFavoriteUseCase.swift
//  WisataID
//
//  Created by ais on 24/11/26.
//

import Combine
import WisataIDCore

struct PreviewFavoriteUseCase: FavoriteUseCase {
    func getFavorites() -> AnyPublisher<[TourismModel], Error> {
        return Just([
            TourismModel(
                id: 100,
                name: "Borobudur Temple",
                description: "A historic Buddhist temple in Central Java.",
                address: "Magelang, Central Java",
                longitude: 110.2038,
                latitude: -7.6079,
                image: "https://cdn.pixabay.com/photo/2016/01/18/04/26/kelimutu-1145980_1280.jpg"
            )
        ])
        .setFailureType(to: Error.self)
        .eraseToAnyPublisher()
    }

    func addFavorite(
        _ destination: TourismModel
    ) -> AnyPublisher<Bool, Error> {
        return Just(true)
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }

    func removeFavorite(id: Int) -> AnyPublisher<Bool, Error> {
        return Just(true)
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }

    func isFavorite(id: Int) -> AnyPublisher<Bool, Error> {
        return Just(false)
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }
}
