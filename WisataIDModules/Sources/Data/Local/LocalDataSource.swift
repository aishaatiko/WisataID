//
//  LocalDataSource.swift
//  WisataID
//
//  Created by ais on 19/11/26.
//

import Combine
import Foundation
import SwiftData

public protocol LocalDataSourceProtocol: AnyObject {
    func getFavorites() -> AnyPublisher<[TourismEntity], Error>
    func saveFavorite(_ destination: TourismEntity) -> AnyPublisher<Bool, Error>
    func removeFavorite(id: Int) -> AnyPublisher<Bool, Error>
    func isFavorite(id: Int) -> AnyPublisher<Bool, Error>
}

public final class LocalDataSource: LocalDataSourceProtocol {
    private let context: ModelContext

    public init(context: ModelContext) {
        self.context = context
    }

    public func getFavorites() -> AnyPublisher<[TourismEntity], Error> {
        return Future<[TourismEntity], Error> { completion in
            do {
                let favorites = try self.context.fetch(
                    FetchDescriptor<TourismEntity>()
                )
                completion(.success(favorites))
            } catch {
                completion(.failure(error))
            }
        }
        .eraseToAnyPublisher()
    }

    public func saveFavorite(
        _ destination: TourismEntity
    ) -> AnyPublisher<Bool, Error> {
        return Future<Bool, Error> { completion in
            do {
                let id = destination.id
                var descriptor = FetchDescriptor<TourismEntity>(
                    predicate: #Predicate { $0.id == id }
                )
                descriptor.fetchLimit = 1

                let existing = try self.context.fetch(descriptor)

                if existing.isEmpty {
                    self.context.insert(destination)
                    try self.context.save()
                }

                completion(.success(true))
            } catch {
                completion(.failure(error))
            }
        }
        .eraseToAnyPublisher()
    }

    public func removeFavorite(id: Int) -> AnyPublisher<Bool, Error> {
        return Future<Bool, Error> { completion in
            do {
                let descriptor = FetchDescriptor<TourismEntity>(
                    predicate: #Predicate { $0.id == id }
                )

                let favorites = try self.context.fetch(descriptor)

                for favorite in favorites {
                    self.context.delete(favorite)
                }

                try self.context.save()
                completion(.success(true))
            } catch {
                completion(.failure(error))
            }
        }
        .eraseToAnyPublisher()
    }

    public func isFavorite(id: Int) -> AnyPublisher<Bool, Error> {
        return Future<Bool, Error> { completion in
            do {
                var descriptor = FetchDescriptor<TourismEntity>(
                    predicate: #Predicate { $0.id == id }
                )
                descriptor.fetchLimit = 1

                let favorites = try self.context.fetch(descriptor)
                completion(.success(!favorites.isEmpty))
            } catch {
                completion(.failure(error))
            }
        }
        .eraseToAnyPublisher()
    }
}
