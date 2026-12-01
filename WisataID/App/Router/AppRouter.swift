//
//  AppRouter.swift
//  WisataID
//
//  Created by ais on 20/11/26.
//
import SwiftUI

enum AppRoute: Hashable {
    case detail(id: Int)

    @ViewBuilder
    func destination(using presenterFactory: PresenterFactory) -> some View {
        switch self {
        case .detail(let id):
            DetailView(
                id: id,
                presenter: presenterFactory.makeDetailPresenter()
            )
        }
    }
}

@Observable
class AppRouter {
    var homePath = NavigationPath()
    var favoritePath = NavigationPath()

    func navigate(to route: AppRoute, from tab: Tab) {
        switch tab {
        case .home:
            homePath.append(route)
        case .favorite:
            favoritePath.append(route)
        }
    }
}

enum Tab {
    case home
    case favorite
}

struct AppNavigationModifier: ViewModifier {
    let presenterFactory: PresenterFactory

    func body(content: Content) -> some View {
        content
            .navigationDestination(for: AppRoute.self) { route in
                route.destination(using: presenterFactory)
            }
    }
}

extension View {
    func appNavigation(presenterFactory: PresenterFactory) -> some View {
        modifier(AppNavigationModifier(presenterFactory: presenterFactory))
    }
}
