//
//  ContentView.swift
//  WisataID
//
//  Created by ais on 19/11/26.
//

import Common
import SwiftUI

struct ContentView: View {
    @State private var router = AppRouter()
    private let viewFactory: ViewFactory

    init(viewFactory: ViewFactory) {
        self.viewFactory = viewFactory
    }

    var body: some View {
        TabView {
            NavigationStack(path: $router.homePath) {
                viewFactory.makeTabView(for: .home)
                    .appNavigation(viewFactory: viewFactory)
            }
            .tabItem {
                Label("tab_home".localized, systemImage: "house")
            }

            NavigationStack(path: $router.favoritePath) {
                viewFactory.makeTabView(for: .favorite)
                    .appNavigation(viewFactory: viewFactory)
            }
            .tabItem {
                Label("tab_favorite".localized, systemImage: "heart")
            }

            NavigationStack {
                viewFactory.makeTabView(for: .about)
            }
            .tabItem {
                Label("tab_about".localized, systemImage: "person")
            }
        }
        .environment(router)
        .tint(.darkGreen)
        .background(Color.lightGreen)
    }
}
