//
//  SearchInteractor.swift
//  WisataID
//
//  Created by ais on 23/11/26.
//
import Combine

protocol SearchUseCase {
    func searchDestinations(query: String) -> AnyPublisher<[TourismModel], Error>
}

final class SearchInteractor: SearchUseCase {
    private let repository: TourismRepository

    init(repository: TourismRepository) {
        self.repository = repository
    }

    func searchDestinations(query: String) -> AnyPublisher<[TourismModel], Error> {
        repository.searchDestinations(query: query)
    }
}
