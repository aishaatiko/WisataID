//
//  TourismMapper.swift
//  WisataID
//
//  Created by ais on 19/11/26.
//

import Foundation
import WisataIDCore

//public struct TourismMapper: GenericMapper {
//    public typealias Response = TourismResponse
//    public typealias Entity = TourismEntity
//    public typealias Domain = TourismModel

public struct TourismMapper {

    static func mapTourismResponsesToEntities(
        input responses: [TourismResponse]
    ) -> [TourismEntity] {
        return responses.compactMap { response in
            guard
                let id = response.id,
                let name = response.name,
                let description = response.description,
                let address = response.address,
                let longitude = response.longitude,
                let latitude = response.latitude,
                let image = response.image
            else {
                return nil
            }

            return TourismEntity(
                id: id,
                name: name,
                descriptionText: description,
                address: address,
                longitude: longitude,
                latitude: latitude,
                image: image
            )
        }
    }

    static func mapTourismEntitiesToDomains(
        input entities: [TourismEntity]
    ) -> [TourismModel] {
        return entities.map { entity in
            return TourismModel(
                id: entity.id,
                name: entity.name,
                description: entity.descriptionText,
                address: entity.address,
                longitude: entity.longitude,
                latitude: entity.latitude,
                image: entity.image
            )
        }
    }

    static func mapTourismDomainToEntity(
        input domain: TourismModel
    ) -> TourismEntity {
        return TourismEntity(
            id: domain.id,
            name: domain.name,
            descriptionText: domain.description,
            address: domain.address,
            longitude: domain.longitude,
            latitude: domain.latitude,
            image: domain.image
        )
    }

    static func mapTourismResponsesToDomains(
        input responses: [TourismResponse]
    ) -> [TourismModel] {
        return responses.compactMap { response in
            try? mapTourismResponseToDomain(input: response)
        }
    }

    static func mapTourismResponseToDomain(
        input response: TourismResponse
    ) throws -> TourismModel {
        guard
            let id = response.id,
            let name = response.name,
            let description = response.description,
            let address = response.address,
            let longitude = response.longitude,
            let latitude = response.latitude,
            let image = response.image
        else {
            throw URLError(.cannotParseResponse)
        }

        return TourismModel(
            id: id,
            name: name,
            description: description,
            address: address,
            longitude: longitude,
            latitude: latitude,
            image: image
        )
    }
}
