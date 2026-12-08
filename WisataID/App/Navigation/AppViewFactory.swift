//
//  AppViewFactory.swift
//  WisataID
//
//  Created by ais on 07/12/26.
//

import About
import Common
import Detail
import Favorite
import Home
import SwiftUI
import Swinject

final class AppViewFactory: ViewFactory {
    private let resolver: Resolver

    init(resolver: Resolver) {
        self.resolver = resolver
    }

    func makeTabView(for tab: AppTab) -> AnyView {
        switch tab {
        case .home:
            return AnyView(HomeView(presenter: resolve()))
        case .favorite:
            return AnyView(FavoriteView(presenter: resolve()))
        case .about:
            return AnyView(AboutView())
        }
    }

    func makeDestination(for route: AppRoute) -> AnyView {
        switch route {
        case .detail(let id):
            return AnyView(DetailView(id: id, presenter: resolve()))
        }
    }

    private func resolve<T>(_ type: T.Type = T.self) -> T {
        guard let service = resolver.resolve(type) else {
            fatalError("Failed to resolve \(String(describing: type))")
        }
        return service
    }
}
