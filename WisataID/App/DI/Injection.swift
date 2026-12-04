//
//  Injection.swift
//  WisataID
//
//  Created by ais on 19/11/26.
//

import Data
import Detail
import Favorite
import Home
import SwiftData
import Swinject
import WisataIDCore

final class Injection {
    private static let container = Container()
    private static var isInitialized = false

    static func initialize(context: ModelContext) {
        guard !isInitialized else {
            return
        }

        registerDataSources(context: context)
        registerTourismDependencies()
        registerFavoriteDependencies()
        registerPresenters()
        registerPresenterFactory()

        isInitialized = true
    }

    private static func registerDataSources(context: ModelContext) {
        container.register(RemoteDataSourceProtocol.self) { _ in
            RemoteDataSource()
        }

        container.register(LocalDataSourceProtocol.self) { _ in
            LocalDataSource(context: context)
        }
    }

    private static func registerTourismDependencies() {
        container.register(TourismRepository.self) { resolver in
            guard let remoteDataSource = resolver.resolve(RemoteDataSourceProtocol.self) else {
                fatalError("Failed to resolve RemoteDataSourceProtocol")
            }

            return TourismRepositoryImpl(
                remoteDataSource: remoteDataSource
            )
        }

        container.register(HomeUseCase.self) { resolver in
            guard let repository = resolver.resolve(TourismRepository.self) else {
                fatalError("Failed to resolve TourismRepository")
            }

            return HomeInteractor(repository: repository)
        }

        container.register(DetailUseCase.self) { resolver in
            guard let repository = resolver.resolve(TourismRepository.self) else {
                fatalError("Failed to resolve TourismRepository")
            }

            return DetailInteractor(repository: repository)
        }

        container.register(SearchUseCase.self) { resolver in
            guard let repository = resolver.resolve(TourismRepository.self) else {
                fatalError("Failed to resolve TourismRepository")
            }

            return SearchInteractor(repository: repository)
        }
    }

    private static func registerFavoriteDependencies() {
        container.register(FavoriteRepository.self) { resolver in
            guard let localDataSource = resolver.resolve(LocalDataSourceProtocol.self) else {
                fatalError("Failed to resolve LocalDataSourceProtocol")
            }

            return FavoriteRepositoryImpl(
                localDataSource: localDataSource
            )
        }

        container.register(FavoriteUseCase.self) { resolver in
            guard let repository = resolver.resolve(FavoriteRepository.self) else {
                fatalError("Failed to resolve FavoriteRepository")
            }

            return FavoriteInteractor(repository: repository)
        }
    }

    private static func registerPresenters() {
        container.register(HomePresenter.self) { resolver in
            guard
                let homeUseCase = resolver.resolve(HomeUseCase.self),
                let searchUseCase = resolver.resolve(SearchUseCase.self)
            else {
                fatalError("Failed to resolve HomeUseCase or SearchUseCase")
            }

            return HomePresenter(
                homeUseCase: homeUseCase,
                searchUseCase: searchUseCase
            )
        }

        container.register(DetailPresenter.self) { resolver in
            guard
                let detailUseCase = resolver.resolve(DetailUseCase.self),
                let favoriteUseCase = resolver.resolve(FavoriteUseCase.self)
            else {
                fatalError("Failed to resolve DetailUseCase or FavoriteUseCase")
            }

            return DetailPresenter(
                detailUseCase: detailUseCase,
                favoriteUseCase: favoriteUseCase
            )
        }

        container.register(FavoritePresenter.self) { resolver in
            guard let favoriteUseCase = resolver.resolve(FavoriteUseCase.self) else {
                fatalError("Failed to resolve FavoriteUseCase")
            }

            return FavoritePresenter(favoriteUseCase: favoriteUseCase)
        }
    }

    private static func registerPresenterFactory() {
        container.register(PresenterFactory.self) { resolver in
            SwinjectPresenterFactory(resolver: resolver)
        }
    }

    static func resolve<T>(_ type: T.Type) -> T? {
        return container.resolve(type)
    }
}
