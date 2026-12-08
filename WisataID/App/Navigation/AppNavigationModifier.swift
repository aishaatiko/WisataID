//
//  AppNavigationModifier.swift
//  WisataID
//
//  Created by ais on 07/12/26.
//

import Common
import SwiftUI

struct AppNavigationModifier: ViewModifier {
    let viewFactory: ViewFactory

    func body(content: Content) -> some View {
        content
            .navigationDestination(for: AppRoute.self) { route in
                viewFactory.makeDestination(for: route)
            }
    }
}

extension View {
    func appNavigation(viewFactory: ViewFactory) -> some View {
        modifier(AppNavigationModifier(viewFactory: viewFactory))
    }
}
