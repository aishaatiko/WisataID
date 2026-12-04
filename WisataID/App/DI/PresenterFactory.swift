//
//  PresenterFactory.swift
//  WisataID
//
//  Created by ais on 25/11/26.
//

import Detail
import Favorite
import Home
import Swinject

protocol PresenterFactory {
    func makeHomePresenter() -> HomePresenter
    func makeFavoritePresenter() -> FavoritePresenter
    func makeDetailPresenter() -> DetailPresenter
}

final class SwinjectPresenterFactory: PresenterFactory {

    private let resolver: Resolver

    init(resolver: Resolver) {
        self.resolver = resolver
    }

    func makeHomePresenter() -> HomePresenter {
        guard let presenter = resolver.resolve(HomePresenter.self) else {
            fatalError("Failed to resolve HomePresenter")
        }

        return presenter
    }

    func makeFavoritePresenter() -> FavoritePresenter {
        guard let presenter = resolver.resolve(FavoritePresenter.self) else {
            fatalError("Failed to resolve FavoritePresenter")
        }

        return presenter
    }

    func makeDetailPresenter() -> DetailPresenter {
        guard let presenter = resolver.resolve(DetailPresenter.self) else {
            fatalError("Failed to resolve DetailPresenter")
        }

        return presenter
    }
}
