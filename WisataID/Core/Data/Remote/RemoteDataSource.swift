//
//  RemoteDataSource.swift
//  WisataID
//
//  Created by ais on 19/11/26.
//

import Alamofire
import Combine
import Foundation

protocol RemoteDataSourceProtocol {
    func getDestinations() -> AnyPublisher<[TourismResponse], Error>

    func getDestination(id: Int) -> AnyPublisher<TourismResponse, Error>

    func searchDestinations(query: String) -> AnyPublisher<[TourismResponse], Error>
}

class RemoteDataSource: RemoteDataSourceProtocol {
    private let session: Session

    init(session: Session = AF) {
        self.session = session
    }

    func getDestinations() -> AnyPublisher<[TourismResponse], Error> {
        return Future<[TourismResponse], Error> { completion in
            self.session.request(Endpoints.Gets.destinations.url)
                .validate()
                .responseDecodable(of: TourismListResponse.self) { response in
                    switch response.result {
                    case .success(let value):
                        completion(.success(value.places))
                    case .failure(let error):
                        completion(.failure(error))
                    }
                }
        }
        .eraseToAnyPublisher()
    }

    func getDestination(id: Int) -> AnyPublisher<TourismResponse, Error> {
        return Future<TourismResponse, Error> { completion in
            self.session.request(Endpoints.Gets.detail(id: id).url)
                .validate()
                .responseDecodable(of: TourismDetailResponse.self) { response in
                    switch response.result {
                    case .success(let value):
                        completion(.success(value.place))
                    case .failure(let error):
                        completion(.failure(error))
                    }
                }
        }
        .eraseToAnyPublisher()
    }

    func searchDestinations(query: String) -> AnyPublisher<[TourismResponse], Error> {
        return Future<[TourismResponse], Error> { completion in
            self.session.request(Endpoints.Gets.search(query: query).url)
                .validate()
                .responseDecodable(of: TourismListResponse.self) { response in
                    switch response.result {
                    case .success(let value):
                        completion(.success(value.places))
                    case .failure(let error):
                        completion(.failure(error))
                    }
                }
        }
        .eraseToAnyPublisher()
    }
}
