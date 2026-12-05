//
//  RemoteDataSource.swift
//  WisataID
//
//  Created by ais on 19/11/26.
//

import Alamofire
import Combine

public protocol RemoteDataSourceProtocol {
    func getDestinations() -> AnyPublisher<[TourismResponse], Error>
    func getDestination(id: Int) -> AnyPublisher<TourismResponse, Error>
    func searchDestinations(query: String) -> AnyPublisher<[TourismResponse], Error>
}

public class RemoteDataSource: RemoteDataSourceProtocol {

    private let session: Session

    public init(session: Session = AF) {
        self.session = session
    }

    public func getDestinations() -> AnyPublisher<[TourismResponse], Error> {
        request(
            Endpoint(path: "/list"),
            as: TourismListResponse.self
        )
        .map(\.places)
        .eraseToAnyPublisher()
    }

    public func getDestination(id: Int) -> AnyPublisher<TourismResponse, Error> {
        request(
            Endpoint(path: "/detail/\(id)"),
            as: TourismDetailResponse.self
        )
        .map(\.place)
        .eraseToAnyPublisher()
    }

    public func searchDestinations(query: String) -> AnyPublisher<[TourismResponse], Error> {
        request(
            Endpoint(
                path: "/search",
                parameters: ["q": query]
            ),
            as: TourismListResponse.self
        )
        .map(\.places)
        .eraseToAnyPublisher()
    }

    private func request<T: Decodable>(
        _ endpoint: Endpoint,
        as type: T.Type
    ) -> AnyPublisher<T, Error> {
        session.request(
            endpoint.url,
            parameters: endpoint.parameters,
            encoding: URLEncoding.default
        )
        .validate()
        .publishDecodable(type: T.self)
        .value()
        .mapError { $0 as Error }
        .eraseToAnyPublisher()
    }
}
