//
//  FavoriteRepository.swift
//  WisataID
//
//  Created by ais on 19/11/26.
//

import Combine

protocol FavoriteRepository {
    func getFavorites() -> AnyPublisher<[TourismModel], Error>
    func addFavorite(_ destination: TourismModel) -> AnyPublisher<Bool, Error>
    func removeFavorite(id: Int) -> AnyPublisher<Bool, Error>
    func isFavorite(id: Int) -> AnyPublisher<Bool, Error>
}
