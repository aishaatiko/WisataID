//
//  AppRouter.swift
//  WisataIDModules
//
//  Created by ais on 02/12/26.
//

import SwiftUI

public enum AppRoute: Hashable {
    case detail(id: Int)
}

public enum Tab {
    case home
    case favorite
}

@Observable
public class AppRouter {
    public var homePath = NavigationPath()
    public var favoritePath = NavigationPath()

    public init() {}

    public func navigate(to route: AppRoute, from tab: Tab) {
        switch tab {
        case .home:
            homePath.append(route)
        case .favorite:
            favoritePath.append(route)
        }
    }
}
