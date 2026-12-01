//
//  FavoriteInteractor.swift
//  WisataID
//
//  Created by ais on 19/11/26.
//

import Combine

protocol FavoriteUseCase {
    func getFavorites() -> AnyPublisher<[TourismModel], Error>
    func addFavorite(_ destination: TourismModel) -> AnyPublisher<Bool, Error>
    func removeFavorite(id: Int) -> AnyPublisher<Bool, Error>
    func isFavorite(id: Int) -> AnyPublisher<Bool, Error>
}

final class FavoriteInteractor: FavoriteUseCase {
    private let repository: FavoriteRepository

    init(repository: FavoriteRepository) {
        self.repository = repository
    }

    func getFavorites() -> AnyPublisher<[TourismModel], Error> {
        return repository.getFavorites()
    }

    func addFavorite(
        _ destination: TourismModel
    ) -> AnyPublisher<Bool, Error> {
        return repository.addFavorite(destination)
    }

    func removeFavorite(id: Int) -> AnyPublisher<Bool, Error> {
        return repository.removeFavorite(id: id)
    }

    func isFavorite(id: Int) -> AnyPublisher<Bool, Error> {
        return repository.isFavorite(id: id)
    }
}
