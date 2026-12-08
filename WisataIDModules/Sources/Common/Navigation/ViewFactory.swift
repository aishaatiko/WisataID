//
//  ViewFactory.swift
//  WisataIDModules
//
//  Created by ais on 07/12/26.
//

import SwiftUI

public enum AppTab {
    case home
    case favorite
    case about
}

public protocol ViewFactory {
    func makeTabView(for tab: AppTab) -> AnyView
    func makeDestination(for route: AppRoute) -> AnyView
}
