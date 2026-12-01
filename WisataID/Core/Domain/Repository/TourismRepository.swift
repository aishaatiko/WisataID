//
//  TourismRepository.swift
//  WisataID
//
//  Created by ais on 19/11/26.
//

import Combine

protocol TourismRepository {
    func getDestinations() -> AnyPublisher<[TourismModel], Error>
    func getDestination(id: Int) -> AnyPublisher<TourismModel, Error>
    func searchDestinations(query: String) -> AnyPublisher<[TourismModel], Error>
}
