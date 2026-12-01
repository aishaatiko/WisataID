//
//  ContentView.swift
//  WisataID
//
//  Created by ais on 19/11/26.
//

import SwiftUI

struct ContentView: View {
    @State private var router = AppRouter()

    private let homePresenter: HomePresenter
    private let favoritePresenter: FavoritePresenter
    private let presenterFactory: PresenterFactory

    init(presenterFactory: PresenterFactory) {
        self.presenterFactory = presenterFactory
        self.homePresenter = presenterFactory.makeHomePresenter()
        self.favoritePresenter = presenterFactory.makeFavoritePresenter()
    }

    var body: some View {
        TabView {
            NavigationStack(path: $router.homePath) {
                HomeView(presenter: homePresenter)
                    .appNavigation(presenterFactory: presenterFactory)
            }
            .tabItem {
                Label("Home", systemImage: "house")
            }

            NavigationStack(path: $router.favoritePath) {
                FavoriteView(presenter: favoritePresenter)
                    .appNavigation(presenterFactory: presenterFactory)
            }
            .tabItem {
                Label("Favorite", systemImage: "heart")
            }

            NavigationStack {
                AboutView()
            }
            .tabItem {
                Label("About", systemImage: "person")
            }
        }
        .environment(router)
        .tint(.darkGreen)
        .background(Color.lightGreen)
    }
}
