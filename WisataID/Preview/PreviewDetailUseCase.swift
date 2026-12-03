//
//  PreviewDetailUseCase.swift
//  WisataID
//
//  Created by ais on 24/11/26.
//

import Combine
import WisataIDCore

struct PreviewDetailUseCase: DetailUseCase {
    func getDestination(id: Int) -> AnyPublisher<TourismModel, Error> {
        return Just(
            TourismModel(
                id: 1,
                name: "TN Kelimutu",
                description: "Taman Nasional Kelimutu terletak di Flores, Indonesia.",
                address: "Detusoko, Kabupaten Ende, NTT",
                longitude: 121.791432,
                latitude: -8.7415482,
                image: ""
            )
        )
        .setFailureType(to: Error.self)
        .eraseToAnyPublisher()
    }
}
