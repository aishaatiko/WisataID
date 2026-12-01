//
//  DetailInteractor.swift
//  WisataID
//
//  Created by ais on 19/11/26.
//

import Combine

protocol DetailUseCase {
    func getDestination(id: Int) -> AnyPublisher<TourismModel, Error>
}

final class DetailInteractor: DetailUseCase {
    private let repository: TourismRepository

    init(repository: TourismRepository) {
        self.repository = repository
    }

    func getDestination(id: Int) -> AnyPublisher<TourismModel, Error> {
        return repository.getDestination(id: id)
    }
}
