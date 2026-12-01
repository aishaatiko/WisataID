//
//  HomeInteractor.swift
//  WisataID
//
//  Created by ais on 19/11/26.
//

import Combine

protocol HomeUseCase {
    func getDestinations() -> AnyPublisher<[TourismModel], Error>
}

class HomeInteractor: HomeUseCase {
    private let repository: TourismRepository

    init(repository: TourismRepository) {
        self.repository = repository
    }

    func getDestinations() -> AnyPublisher<[TourismModel], Error> {
        repository.getDestinations()
    }
}
