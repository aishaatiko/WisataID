//
//  AppRouter.swift
//  WisataID
//
//  Created by ais on 20/11/26.
//

import Common
import Detail
import SwiftUI

extension AppRoute {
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
